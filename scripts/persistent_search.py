"""OMEGA durable, bounded research batches. Run from the source checkout.
The progress worktree is the durable authority, not Actions cache/artifacts.
Every completed batch is pushed before proof search starts.
"""
import argparse
import concurrent.futures
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time
from datetime import datetime, timezone

SHARDS=4
KEYS=('cursor','tested','wrong','budget_exceeded','skipped','survivors_total')

def read(p):
    return json.loads(p.read_text())

def write(p,data):
    p.parent.mkdir(parents=True,exist_ok=True)
    tmp=p.with_suffix(p.suffix+'.tmp')
    tmp.write_text(json.dumps(data,indent=2)+'\n')
    os.replace(tmp,p)

def git(state,*args):
    return subprocess.run(['git','-C',str(state),*args],check=True,text=True,capture_output=True).stdout.strip()

def publish(state,message):
    git(state,'add','progress','history')
    if not git(state,'status','--porcelain'):return
    print(git(state,'commit','-m',message),flush=True)
    # No force push. If another writer has advanced the branch, fail rather than overwrite.
    print(git(state,'push','origin','HEAD:refs/heads/progress'),flush=True)
    print('Durable commit:',git(state,'rev-parse','HEAD'),flush=True)

def validate(d,seed):
    assert d.get('seed',seed)==seed and d.get('shards',SHARDS)==SHARDS
    assert all(isinstance(d[k],int) and d[k]>=0 for k in KEYS[:-1])
    assert d['cursor']==d['tested']+d['skipped']
    assert d['tested']>=d['wrong']+d['budget_exceeded']
    assert isinstance(d['corpus'],list) and isinstance(d['elite'],list)
    d.setdefault('survivors_total',len(d['survivors']))
    assert d['tested']==d['wrong']+d['budget_exceeded']+d['survivors_total']
    return d

def publish_status(state,obj):
    q=state/'progress/pending-traces.json'
    obj['pending_traces']=len(read(q)) if q.exists() else 0
    obj['updated_utc']=datetime.now(timezone.utc).isoformat()
    write(state/'progress/status.json',obj)
    t=obj['totals']
    lines=['# OMEGA — live research progress','',f"Updated (UTC): {obj['updated_utc']}",f"Run: {obj['run']} | Phase: {obj['phase']}",'', '| Metric | Cumulative |','|---|---:|']
    for label,k in [('Iterations','cursor'),('Evaluated candidates','tested'),('Wrong answers','wrong'),('Budget exceeded','budget_exceeded'),('Skipped indices','skipped'),('Empirical survivors','survivors_total')]:
        lines.append(f'| {label} | {t[k]:,} |')
    lines.extend(['',f"Pending trace certificates (not verified): {obj['pending_traces']}",'',f"Verified candidate target: {obj.get('verified_target',False)}",'','| Shard | Cursor | Next indexed machine |','|---|---:|---:|'])
    for x in obj['shards']:
        lines.append(f"| {x['seed']} | {x['cursor']:,} | {x['next_indexed_machine']:,} |")
    lines.extend(['','Finite tests and certified auxiliary lemmas do not establish P=NP.','[Full history](../history)',''])
    p=state/'progress/REPORT.md'; tmp=p.with_suffix('.tmp'); tmp.write_text('\n'.join(lines)); os.replace(tmp,p)

def status(state,run,phase):
    shards=[]
    for seed in range(SHARDS):
        d=validate(read(state/'progress'/f'machines-{seed}.json'),seed)
        shards.append(dict(seed=seed,**{k:d[k] for k in KEYS},
            counterexamples=len(d['corpus']),
            next_indexed_machine=((d['cursor']+1)//2)*SHARDS+seed))
    totals={k:sum(x[k] for x in shards) for k in KEYS}
    obj=dict(schema=1,run=run,phase=phase,source_commit=os.getenv('GITHUB_SHA','local'),
             shard_count=SHARDS,totals=totals,shards=shards)
    publish_status(state,obj)
    print('PROGRESS',json.dumps(obj),flush=True)
    return obj

def migrate(state,source):
    p=state/'progress'; p.mkdir(exist_ok=True)
    existing=list(p.glob('machines-*.json'))
    if existing:
        if len(existing)!=SHARDS:raise RuntimeError('Partial durable state: refusing to restart')
        for seed in range(SHARDS):validate(read(p/f'machines-{seed}.json'),seed)
        return
    if not source or not source.is_dir():raise RuntimeError('Missing migration artifacts; refusing to start at zero')
    entries=[]
    for seed in range(SHARDS):
        matches=list(source.rglob(f'machines-{seed}.json'))
        if len(matches)!=1:raise RuntimeError(f'Expected exactly one migration checkpoint for shard {seed}')
        d=validate(read(matches[0]),seed)
        if d['cursor']<40000:raise RuntimeError('Migration checkpoint predates confirmed V3 progress')
        d['seed']=seed; d['shards']=SHARDS
        entries.append(d)
    archive=state/'history/migration-48471018604'
    shutil.copytree(source,archive,dirs_exist_ok=False)
    for seed,d in enumerate(entries):write(p/f'machines-{seed}.json',d)
    status(state,'migration-48471018604','migrated')
    publish(state,'Migrate confirmed V3 progress and original Lean artifacts')

def run_command(cmd,log,timeout):
    log.parent.mkdir(parents=True,exist_ok=True)
    with log.open('w') as f:
        try:
            result=subprocess.run(cmd,stdout=f,stderr=subprocess.STDOUT,timeout=timeout)
            return result.returncode
        except subprocess.TimeoutExpired:
            f.write('\nTIMEOUT\n')
            return 124

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--state-dir',type=Path,required=True)
    ap.add_argument('--migration-dir',type=Path)
    ap.add_argument('--count',type=int,default=100000)
    ap.add_argument('--rounds',type=int,default=5)
    ap.add_argument('--minutes',type=int,default=20,help='Stop starting new batches after this many minutes')
    ap.add_argument('--migrate-only',action='store_true')
    a=ap.parse_args()
    if not (1<=a.count<=100000 and 1<=a.rounds<=300 and 1<=a.minutes<=330):
        ap.error('count must be 1..100000, rounds 1..300, minutes 1..330')
    state=a.state_dir.resolve()
    migrate(state,a.migration_dir)
    if a.migrate_only:return
    out=Path('out');out.mkdir(exist_ok=True)
    pending=state/'progress/pending-traces.json'
    local_pending=out/'pending-traces.json'
    if pending.exists():shutil.copy2(pending,local_pending)
    def save_pending():
        if local_pending.exists():write(pending,read(local_pending))
    def proof_phase_name(base):
        return base+'-with-pending' if pending.exists() and read(pending) else base
    run_id=os.getenv('GITHUB_RUN_ID','local')+'-'+os.getenv('GITHUB_RUN_ATTEMPT','1')
    history=state/'history'/run_id
    history.mkdir(parents=True,exist_ok=True)
    deadline=time.monotonic()+a.minutes*60
    print(f'Bounded search: up to {a.rounds} batches; no new batches after {a.minutes} minutes',flush=True)
    # Recheck the saved failed batch before advancing; never discard its samples.
    previous=read(state/'progress/status.json')
    if previous.get('verified_target'):
        print('Verified candidate already archived; paused for independent audit.',flush=True)
        return
    if previous['phase'].endswith(('-proof-error','-search','-retry-error')):
        retry=history/'retry-previous'
        retry.mkdir(exist_ok=False)
        for seed in range(SHARDS):
            src=state/'progress'/f'machines-{seed}.json'
            shutil.copy2(src,out/src.name)
        rc=run_command([sys.executable,'generators/candidate_proofs.py','--retry-pending'],retry/'candidate_proofs.log',480)
        save_pending()
        folder=out/'candidate-proofs'
        if folder.exists():shutil.copytree(folder,retry/'candidate-proofs')
        write(retry/'verification.json',dict(exit_code=rc,previous=previous))
        obj=status(state,run_id,proof_phase_name('previous-retry-verified') if rc==0 else 'previous-retry-error')
        report=folder/'report.json'
        obj['verified_target']=rc==0 and report.exists() and any(x['kind']=='target' and x['accepted'] for x in read(report))
        publish_status(state,obj)
        publish(state,f'OMEGA {run_id}: recheck prior proof failure without advancing cursors')
        if rc:raise SystemExit('Previous proof failure still unresolved; checkpoint preserved')
        if obj['verified_target']:return
    def worker(seed,batch):
        src=state/'progress'/f'machines-{seed}.json'
        dest=out/src.name
        shutil.copy2(src,dest)
        before=validate(read(src),seed)
        rc=run_command([sys.executable,'synthesis/machines.py','--seed',str(seed),
            '--shards',str(SHARDS),'--count',str(a.count),'--resume','--require-checkpoint',
            '--fresh-samples'],batch/f'shard-{seed}.log',180)
        after=validate(read(dest),seed)
        # A partial checkpoint is valid if atomic save completed before interruption.
        if not before['cursor']<=after['cursor']<=before['cursor']+a.count:
            raise RuntimeError('Cursor moved outside assigned range')
        if rc==0 and after['cursor']!=before['cursor']+a.count:
            raise RuntimeError('Successful worker did not finish assigned range')
        if after['cursor']>before['cursor']:
            write(src,after)
            write(batch/f'shard-{seed}-samples.json',after['rejections'])
        return dict(seed=seed,start=before['cursor'],end=after['cursor'],exit_code=rc)
    for i in range(1,a.rounds+1):
        if time.monotonic()>=deadline:
            print('Time budget reached; last completed checkpoint remains durable',flush=True)
            break
        batch=history/f'batch-{i:02}'
        batch.mkdir(exist_ok=False)
        # Two concurrent workers on a regular hosted runner; all four shards advance.
        with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
            futures=[pool.submit(worker,seed,batch) for seed in range(SHARDS)]
            results=[]
            for seed,future in enumerate(futures):
                try:results.append(future.result())
                except Exception as exc:results.append(dict(seed=seed,error=str(exc),exit_code=1))
        write(batch/'ranges.json',results)
        obj=status(state,run_id,f'batch-{i:02}-search')
        write(batch/'summary.json',obj)
        publish(state,f'OMEGA {run_id} batch {i}: checkpoint and samples')
        if any(r['exit_code'] for r in results):
            raise SystemExit('Worker interrupted or failed; durable checkpoint saved')
        # Each proof phase starts from the exact committed search snapshot.
        for name in ('proofs','invariants','candidate-proofs'):
            folder=out/name
            if folder.exists():shutil.rmtree(folder)
        proof_rc={}
        for script in ('proof_search','invariants','candidate_proofs'):
            cmd=[sys.executable,f'generators/{script}.py']
            if script=='candidate_proofs' and i==1 and not previous['phase'].endswith(('-proof-error','-search','-retry-error')):
                cmd.append('--retry-pending')
            proof_rc[script]=run_command(cmd,batch/f'{script}.log',480 if script=='candidate_proofs' else 180)
        save_pending()
        for name in ('proofs','invariants','candidate-proofs'):
            folder=out/name
            if folder.exists():shutil.copytree(folder,batch/name)
        verified_target=False
        report=out/'candidate-proofs/report.json'
        if proof_rc['candidate_proofs']==0 and report.exists():
            verified_target=any(x['kind']=='target' and x['accepted'] for x in read(report))
        write(batch/'verification.json',dict(exit_codes=proof_rc,verified_target=verified_target,pending_traces=len(read(pending)) if pending.exists() else 0))
        obj=status(state,run_id,proof_phase_name(f'batch-{i:02}-verified') if not any(proof_rc.values()) else f'batch-{i:02}-proof-error')
        obj['verified_target']=verified_target
        publish_status(state,obj)
        publish(state,f'OMEGA {run_id} batch {i}: preserve Lean proof attempts and reports')
        if any(proof_rc.values()):raise SystemExit('Proof phase failed; all completed work preserved')
        if verified_target:
            print('A candidate target theorem checked; independent audit required',flush=True)
            break
if __name__=='__main__':main()
