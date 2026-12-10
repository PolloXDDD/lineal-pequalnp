"""Emit concrete machine tables, cross-check transitions on finite cases,
and attempt universally quantified candidate obligations. Fail closed."""
import json, subprocess, re, hashlib, os, argparse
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

class TraceResourceLimit(Exception):
    pass

def chunked_trace(x,f,claim,header,chunk_size=16,max_segments=128):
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
    def drift_conditions(q,a,b):
        # A fixed transition whose scanned symbols never change, moving only
        # into an empty side of a tape (or staying on an unchanged cell).
        if q<2:return None
        nq,wa,wb,da,db=x['table'][(q-2)*9+a[1]*3+b[1]]
        if nq!=q:return None
        conditions=[]
        for label,t,w,d in [('a',a,wa,da),('b',b,wb,db)]:
            l,h,r=t
            if d==0 and w==h:continue
            if d==-1 and not l and h==2:conditions.append((f's.{label}.left = []',f'h{label}empty'))
            elif d==1 and not r and h==2:conditions.append((f's.{label}.right = []',f'h{label}empty'))
            else:return None
        return conditions
    prev=0;j=0
    while prev<budget and q>=2 and drift_conditions(q,a,b) is None:
        if j>=max_segments:
            raise TraceResourceLimit(f'Exceeded {max_segments} explicit segments; deferred for a larger proof budget')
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
    if prev<budget and q>=2:
        remaining=budget-prev
        conditions=drift_conditions(q,a,b)
        assert conditions is not None
        parts=[(f's.state = {q}','hq'),(f's.a.head = {SYMS[a[1]]}','ha'),(f's.b.head = {SYMS[b[1]]}','hb')]+conditions
        predicate=' ∧ '.join(p for p,_ in parts)
        names=[n for _,n in parts]
        src+=f'def Drift (s : Config) : Prop := {predicate}\n'
        src+='theorem drift_step (s : Config) (hs : Drift s) : Drift (step m s) := by\n'
        src+='  unfold Drift at hs\n  rcases hs with ⟨'+', '.join(names)+'⟩\n'
        src+='  simp [Drift, step, m, Sym.idx, Tape.move, '+', '.join(names)+']\n'
        src+='''theorem drift_run (n : Nat) (s : Config) (hs : Drift s) : Drift (run m n s) := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih => exact ih (step m s) (drift_step s hs)
'''
        src+=f'''theorem suffix_state : (run m {remaining} cfg{j}).state = {q} := by
  have h : Drift cfg{j} := by
    unfold Drift
    decide
  have hh := drift_run {remaining} cfg{j} h
  unfold Drift at hh
  exact hh.1
theorem trace_match : {claim} := by
  unfold final
  rw [budget_eq, encoding_match]
  have h : run m {budget} (initial inputBits) = run m {remaining} cfg{j} :=
    (trace_run_add m {prev} {remaining} _).trans (congrArg (run m {remaining}) prefix{j})
  rw [h, suffix_state] <;> decide
'''
        return src+'#print axioms encoding_match\n#print axioms trace_match\n'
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

def atomic_json(path,obj):
    tmp=path.with_suffix('.tmp')
    tmp.write_text(json.dumps(obj,indent=2)+'\n')
    os.replace(tmp,path)

def resource_failure(log):
    # An actual type error or failed equality is not a resource deferral.
    if log.strip()=='timeout':return True
    errors=[line for line in log.splitlines() if 'error:' in line]
    return bool(errors) and all(re.search(r'maximum recursion depth|heartbeat|deterministic timeout|out of memory|stack overflow',line,re.I) for line in errors)

def trace_id(r):
    return hashlib.sha256(json.dumps(r,sort_keys=True,separators=(',',':')).encode()).hexdigest()

def verify_trace(r,path,header,max_segments=128):
    x=r['candidate'];f=r['formula'];actual=r['actual']
    state=1 if actual is True else 0
    expr=f'(final m {x["c"]} {x["d"]} f).state'
    claim=f'{expr} ≥ 2' if actual is None else f'{expr} = {state}'
    bits='['+', '.join(SYMS[b] for b in encode(f))+']'
    src=header+machine(x)+f'def f : Formula := {formula(f)}\n'
    src+=f'theorem encoding_match : encode f = {bits} := by decide\n'
    src+=f'theorem trace_match : {claim} := by decide\n#print axioms encoding_match\n#print axioms trace_match\n'
    budget=x['c']*len(encode(f))+x['d']
    method='direct'
    ok=check(path,src) if budget<=128 else False
    if not ok:
        if budget<=128:
            direct=path.with_name(path.stem+'_direct.lean')
            direct.write_text(path.read_text())
            direct.with_suffix('.log').write_text(path.with_suffix('.log').read_text())
        method='chunked'
        try:
            src=chunked_trace(x,f,claim,header,max_segments=max_segments)
        except TraceResourceLimit as exc:
            path.with_suffix('.log').write_text(str(exc))
            return dict(file=path.name,kind='trace',accepted=False,status='pending_resource',method=method,budget=budget,reason=str(exc))
        ok=check(path,src)
    log=path.with_suffix('.log').read_text()
    status='verified' if ok else 'pending_resource' if resource_failure(log) else 'error'
    return dict(file=path.name,kind='trace',accepted=ok,status=status,method=method,budget=budget,reason='' if ok else log[-1500:])

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--retry-pending',action='store_true')
    args=ap.parse_args()
    OUT.mkdir(parents=True,exist_ok=True)
    report=[]
    header='import Omega.Machine\nopen Omega\nset_option maxHeartbeats 400000\n'
    queue_path=Path('out/pending-traces.json')
    pending=json.loads(queue_path.read_text()) if queue_path.exists() else {}
    def record(r,result,origin):
        key=trace_id(r)
        result['id']=key
        report.append(result)
        if result['status']=='pending_resource':
            previous=pending.get(key,{})
            pending[key]=dict(sample=r,origin=previous.get('origin',origin),
                attempts=previous.get('attempts',0)+1,reason=result['reason'],budget=result['budget'])
        elif result['accepted']:
            pending.pop(key,None)
        atomic_json(queue_path,pending)
        atomic_json(OUT/'report.json',report)
    if args.retry_pending and pending:
        key=min(pending,key=lambda k:(pending[k]['attempts'],k))
        entry=pending[key]
        cap=min(1024,128*2**min(entry['attempts'],3))
        result=verify_trace(entry['sample'],OUT/f'pending_{key[:16]}.lean',header,cap)
        record(entry['sample'],result,entry['origin'])
    for datafile in sorted(Path('out').glob('machines-*.json')):
        data=json.loads(datafile.read_text())
        for i,r in enumerate(data['rejections'][:16]):
            path=OUT/f'{datafile.stem}_trace{i}.lean'
            key=trace_id(r)
            if key in pending:
                # Preserve the exact obligation; do not spend the normal batch budget on it again.
                report.append(dict(file=path.name,kind='trace',accepted=False,status='pending_resource',
                    id=key,budget=pending[key]['budget'],reason='already queued'))
                continue
            record(r,verify_trace(r,path,header),dict(shard=datafile.stem,index=i,cursor=data['cursor']))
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
    atomic_json(OUT/'report.json',report)
    atomic_json(queue_path,pending)
    print('Pending trace obligations:',len(pending),flush=True)
    print('Verified target:',any(r['kind']=='target' and r['accepted'] for r in report))
    if any(r['kind']=='trace' and r.get('status')=='error' for r in report):
        raise SystemExit('Python/Lean trace check failed')
if __name__=='__main__':main()
