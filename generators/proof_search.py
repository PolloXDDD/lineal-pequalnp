"""Bounded tactic portfolio for universally quantified machine lemmas.
Failed elaborations are retained; successful proofs are separately audited."""
import subprocess,json
from pathlib import Path
ROOT=Path('out/proofs')
GOALS=[
('run_zero','∀ (m : Machine) (s : Config), run m 0 s = s'),
('run_succ','∀ (m : Machine) (n : Nat) (s : Config), run m (n+1) s = run m n (step m s)'),
('run_add','∀ (m : Machine) (a b : Nat) (s : Config), run m (a+b) s = run m b (run m a s)'),
]
TACTICS=['intros; rfl','intros; simp [run]','intros; omega','intro m a; induction a with | zero => simp [run] | succ a ih => intro b s; simpa [Nat.succ_add, run] using ih b (step m s)']
def main():
    ROOT.mkdir(parents=True,exist_ok=True)
    report=[]
    for name,goal in GOALS:
        for i,tac in enumerate(TACTICS):
            src=f'import Omega.Machine\nopen Omega\nset_option maxHeartbeats 200000\ntheorem {name} : {goal} := by\n  {tac}\n#print axioms {name}\n'
            path=ROOT/f'{name}_{i}.lean';path.write_text(src)
            try:
                p=subprocess.run(['lake','env','lean',str(path)],capture_output=True,text=True,timeout=30)
                log=p.stdout+p.stderr
                ok=p.returncode==0 and 'sorryAx' not in log and 'native_decide' not in log and 'warning:' not in log
            except subprocess.TimeoutExpired:
                log='timeout';ok=False
            path.with_suffix('.log').write_text(log)
            report.append(dict(goal=name,tactic=i,accepted=ok))
            if ok:break
    (ROOT/'report.json').write_text(json.dumps(report,indent=2))
if __name__=='__main__':main()
