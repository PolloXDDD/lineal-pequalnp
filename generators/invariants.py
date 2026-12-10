"""Synthesize an inductive state invariant by exact abstract reachability.
This over-approximates real executions and may be too weak for correctness.
Python proposes; Lean proves closure over every tape configuration and every step.
"""
import json
from pathlib import Path
from candidate_proofs import machine, check
OUT=Path('out/invariants')
def reachable(table):
    seen={2};todo=[2]
    while todo:
        s=todo.pop()
        if s<2:continue
        for row in table[(s-2)*9:(s-1)*9]:
            t=row[0]
            if t not in seen:seen.add(t);todo.append(t)
    return sorted(seen)
def main():
    OUT.mkdir(parents=True,exist_ok=True)
    report=[]
    for p in sorted(Path('out').glob('machines-*.json')):
        d=json.loads(p.read_text())
        # Try actual surviving candidates and elite hypotheses for infrastructure validation.
        candidates=d['survivors'][:4] or [x for _,x in d['elite'][:2]]
        for i,x in enumerate(candidates):
            states=reachable(x['table'])
            prefix='import Omega.Machine\nopen Omega\nset_option maxHeartbeats 400000\n'+machine(x)
            prefix+=f'def reachable : List Nat := {states}\n'
            prefix+='theorem initial_invariant (bits : List Sym) : (initial bits).state ∈ reachable := by simp [initial, reachable]\n'
            # Split the finite disjunction and all nine scanned-symbol combinations.
            split='  rcases hs with '+' | '.join('h'+str(j) for j in range(len(states)))+'\n' if len(states)>1 else ''
            closure='theorem step_invariant (s : Config) (hs : s.state ∈ reachable) : (step m s).state ∈ reachable := by\n'
            closure+='  cases s with\n  | mk st a b =>\n    simp [reachable] at hs\n'
            if split:closure+='    '+split.strip()+'\n'
            closure+='    all_goals subst st\n    all_goals cases ha : a.head <;> cases hb : b.head <;> simp [step, m, Sym.idx, ha, hb, reachable]\n'
            induction='theorem run_invariant (n : Nat) (s : Config) (hs : s.state ∈ reachable) : (run m n s).state ∈ reachable := by\n  induction n generalizing s with\n  | zero => exact hs\n  | succ n ih => exact ih (step m s) (step_invariant s hs)\n'
            src=prefix+closure+induction+'#print axioms initial_invariant\n#print axioms step_invariant\n#print axioms run_invariant\n'
            dest=OUT/f'{p.stem}_{i}.lean'
            report.append(dict(file=dest.name,states=states,accepted=check(dest,src),survivor=bool(d['survivors'])))
    (OUT/'report.json').write_text(json.dumps(report,indent=2))
    print('Inductive invariants verified:',sum(x['accepted'] for x in report),'/',len(report))
if __name__=='__main__':main()
