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

def chunked_trace(x,f,claim,header,chunk_size=16):
    """Prove long runs by composing small kernel-checked transition certificates."""
    bits=encode(f)
    budget=x['c']*len(bits)+x['d']
    def symbols(seq):
        return '['+', '.join(SYMS[v] for v in seq)+']'
    def tape(t):
        l,h,r=t
        return f'⟨{symbols(l)}, {SYMS[h]}, {symbols(r)}⟩'
    def config(q,a,b):
        return f'⟨{q}, {tape(a)}, {tape(b)}⟩'
    def move(t,w,d):
        l,h,r=t
        if d==0:return (l,w,r)
        if d==-1:return (l[1:],l[0] if l else 2,[w]+r)
        return ([w]+l,r[0] if r else 2,r[1:])
    q=2
    a=([],bits[0] if bits else 2,bits[1:])
    b=([],2,[])
    src=header+machine(x)+f'def f : Formula := {formula(f)}\n'
    src+=f'def inputBits : List Sym := {symbols(bits)}\n'
    src+='theorem encoding_match : encode f = inputBits := by decide\n'
    src+=f'theorem budget_eq : {x["c"]} * (encode f).length + {x["d"]} = {budget} := by decide\n'
    src+='''theorem trace_run_add (m : Machine) (a b : Nat) (s : Config) :
    run m (a+b) s = run m b (run m a s) := by
  induction a generalizing s with
  | zero => simp [run]
  | succ a ih => simpa [Nat.succ_add, run] using ih (step m s)
'''
    src+=f'def cfg0 : Config := {config(q,a,b)}\n'
    src+='theorem prefix0 : run m 0 (initial inputBits) = cfg0 := by rfl\n'
    prev=0;j=0
    while prev<budget and q>=2:
        k=min(chunk_size,budget-prev)
        for _ in range(k):
            if q<2:break
            q,wa,wb,da,db=x['table'][(q-2)*9+a[1]*3+b[1]]
            a=move(a,wa,da);b=move(b,wb,db)
        n=prev+k;j+=1
        src+=f'def cfg{j} : Config := {config(q,a,b)}\n'
        src+=f'theorem segment{j} : run m {k} cfg{j-1} = cfg{j} := by rfl\n'
        src+=f'''theorem prefix{j} : run m {n} (initial inputBits) = cfg{j} := by
  calc
    run m {n} (initial inputBits) = run m {k} (run m {prev} (initial inputBits)) := trace_run_add m {prev} {k} _
    _ = run m {k} cfg{j-1} := congrArg (run m {k}) prefix{j-1}
    _ = cfg{j} := segment{j}
'''
        prev=n
    if prev<budget:
        remaining=budget-prev
        src+='''theorem trace_stable (m : Machine) (s : Config) (h : s.state < 2) (n : Nat) :
    run m n s = s := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [run, step, h] using ih
'''
        src+=f'''theorem full_prefix : run m {budget} (initial inputBits) = cfg{j} := by
  calc
    run m {budget} (initial inputBits) = run m {remaining} (run m {prev} (initial inputBits)) := trace_run_add m {prev} {remaining} _
    _ = run m {remaining} cfg{j} := congrArg (run m {remaining}) prefix{j}
    _ = cfg{j} := trace_stable m cfg{j} (by decide) {remaining}
'''
        last='full_prefix'
    else:last=f'prefix{j}'
    src+=f'theorem trace_match : {claim} := by\n  unfold final\n  rw [budget_eq, encoding_match, {last}] <;> decide\n'
    return src+'#print axioms encoding_match\n#print axioms trace_match\n'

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
            # Long traces use composition immediately; preserve a failed first attempt.
            budget=x['c']*len(encode(f))+x['d']
            method='direct'
            ok=check(path,src) if budget<=128 else False
            if not ok:
                if budget<=128:
                    direct=path.with_name(path.stem+'_direct.lean')
                    direct.write_text(path.read_text())
                    direct.with_suffix('.log').write_text(path.with_suffix('.log').read_text())
                method='chunked'
                ok=check(path,chunked_trace(x,f,claim,header))
            report.append(dict(file=path.name,kind='trace',accepted=ok,method=method,budget=budget))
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
