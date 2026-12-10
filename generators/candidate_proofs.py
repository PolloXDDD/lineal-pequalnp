"""Emit concrete machine tables, cross-check transitions on finite cases,
and attempt universally quantified candidate obligations. Fail closed."""
import json, subprocess, re
from pathlib import Path
import sys
sys.path.insert(0,'synthesis')
from machines import encode

OUT=Path('out/candidate-proofs')
SYMS=['.zero','.one','.blank']
DIRS=['.left','.stay','.right']
def formula(f):
    return '['+', '.join('['+', '.join(f'({abs(x)-1}, {str(x>0).lower()})' for x in c)+']' for c in f)+']'
def machine(x):
    rows=',\n  '.join(f'⟨{n}, {SYMS[a]}, {SYMS[b]}, {DIRS[da+1]}, {DIRS[db+1]}⟩' for n,a,b,da,db in x['table'])
    return f'def m : Machine := ⟨{len(x["table"])//9}, [\n  {rows}]⟩\n'
def check(path,src):
    # Adaptive refinement of proof resources, never of the mathematical claim.
    for depth,heartbeats in [(1024,400000),(4096,1600000),(16384,6400000)]:
        path.write_text(f'set_option maxRecDepth {depth}\n'+src if not src.startswith('import ') else
            src.replace('set_option maxHeartbeats 400000',f'set_option maxHeartbeats {heartbeats}\nset_option maxRecDepth {depth}',1))
        try:
            p=subprocess.run(['lake','env','lean',str(path)],text=True,capture_output=True,timeout=45)
            log=p.stdout+p.stderr
            ok=p.returncode==0 and not re.search(r'sorryAx|native_decide|warning:',log)
        except subprocess.TimeoutExpired:
            ok=False;log='timeout'
        path.with_suffix(f'.{depth}.log').write_text(log)
        if ok:break
        if not re.search(r'recursion depth|heartbeats|timeout',log,re.I):break
    path.with_suffix('.log').write_text(log)
    if not ok:print(path.name,log[-1500:],flush=True)
    return ok

def main():
    OUT.mkdir(parents=True,exist_ok=True)
    report=[]
    header='import Omega.Machine\nopen Omega\nset_option maxHeartbeats 400000\n'
    for datafile in sorted(Path('out').glob('machines-*.json')):
        data=json.loads(datafile.read_text())
        for i,r in enumerate(data['rejections'][:16]):
            x=r['candidate'];f=r['formula'];actual=r['actual']
            state=1 if actual is True else 0
            expr=f'(final m {x["c"]} {x["d"]} f).state'
            claim=f'{expr} ≥ 2' if actual is None else f'{expr} = {state}'
            bits='['+', '.join(SYMS[b] for b in encode(f))+']'
            src=header+machine(x)+f'def f : Formula := {formula(f)}\n'
            src+=f'theorem encoding_match : encode f = {bits} := by decide\n'
            src+=f'theorem trace_match : {claim} := by decide\n#print axioms encoding_match\n#print axioms trace_match\n'
            path=OUT/f'{datafile.stem}_trace{i}.lean'
            report.append(dict(file=path.name,kind='trace',accepted=check(path,src)))
        for i,x in enumerate(data['survivors'][:8]):
            prefix=header+machine(x)
            c,d=x['c'],x['d']
            goals=[
                ('wf','WellFormed m',['decide','simp [WellFormed, m]']),
                ('terminates',f'∀ f : Formula, halted (final m {c} {d} f)',['intro f; simp [final, halted, m, run, step]','intro f; induction f <;> simp_all [final, encode, halted, m, run, step]']),
                ('correct',f'∀ f : Formula, (final m {c} {d} f).state = 1 ↔ Sat f',['intro f; simp [final, Sat, m, run, step]','intro f; induction f <;> simp_all [final, encode, Sat, eval, m, run, step]'])
            ]
            accepted=[]
            for name,goal,tactics in goals:
                for j,tac in enumerate(tactics):
                    decl=f'theorem {name} : {goal} := by\n  {tac}\n'
                    path=OUT/f'{datafile.stem}_candidate{i}_{name}_{j}.lean'
                    ok=check(path,prefix+''.join(accepted)+decl+f'#print axioms {name}\n')
                    report.append(dict(file=path.name,kind=name,accepted=ok))
                    if ok:accepted.append(decl);break
                else:break
            if len(accepted)==3:
                src=prefix+''.join(accepted)+f'theorem final_target : Target m := by\n  exact ⟨wf, {c}, {d}, fun f => ⟨terminates f, correct f⟩⟩\n#print axioms final_target\n'
                path=OUT/f'{datafile.stem}_candidate{i}_FINAL.lean'
                report.append(dict(file=path.name,kind='target',accepted=check(path,src)))
    (OUT/'report.json').write_text(json.dumps(report,indent=2))
    print('Verified target:',any(r['kind']=='target' and r['accepted'] for r in report))
    if any(r['kind']=='trace' and not r['accepted'] for r in report):
        raise SystemExit('Python/Lean trace check failed')
if __name__=='__main__':main()
