"""Fair finite-table search with adaptive corpus, mutation and resumable checkpoints.
Budget rejection applies only to (machine,c,d), not to all possible linear bounds."""
import argparse, itertools, json, random, math, os
from pathlib import Path
from cegis import sat

def encode(f):
    out=[]
    for clause in f:
        out.append(1)
        for x in clause:
            n=abs(x)-1
            k=max(1,n.bit_length())
            out.extend([1,int(x>0)]+[1]*k+[0]+[(n>>i)&1 for i in range(k)])
        out.append(0)
    return out+[0]

def simulate(table,bits,budget):
    tapes=[dict(enumerate(bits)),{}]; heads=[0,0]; state=2
    for t in range(budget+1):
        if state<2:return state==1,t
        if t==budget:break
        a,b=(tapes[j].get(heads[j],2) for j in range(2))
        state,wa,wb,da,db=table[(state-2)*9+a*3+b]
        for j,w,d in [(0,wa,da),(1,wb,db)]:
            tapes[j][heads[j]]=w;heads[j]+=d
    return None,budget

def unpair(z):
    w=(math.isqrt(8*z+1)-1)//2
    b=z-w*(w+1)//2
    return w-b,b

def decode(index):
    ns,z=unpair(index); c,z=unpair(z); d,code=unpair(z)
    ns+=1
    # Restrict resources per run; skipped indices remain visible.
    if ns>32 or c>256 or d>256:return None
    base=(ns+2)*81
    if code>=base**(ns*9):return None
    table=[]
    for _ in range(ns*9):
        code,q=divmod(code,base)
        q,db=divmod(q,3);q,da=divmod(q,3)
        q,wb=divmod(q,3);q,wa=divmod(q,3)
        table.append([q,wa,wb,da-1,db-1])
    return dict(table=table,c=c,d=d)

def random_rule(rng,n):
    return [rng.randrange(n+2),rng.randrange(3),rng.randrange(3),rng.randint(-1,1),rng.randint(-1,1)]

def random_formula(rng):
    n=rng.randint(1,7)
    return [[rng.choice([-1,1])*rng.randint(1,n) for _ in range(rng.randint(0,3))]
            for _ in range(rng.randint(0,25))]

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--seed',type=int,default=0)
    p.add_argument('--count',type=int,default=10000)
    p.add_argument('--shards',type=int,default=4)
    p.add_argument('--resume',action='store_true')
    p.add_argument('--require-checkpoint',action='store_true')
    p.add_argument('--fresh-samples',action='store_true')
    a=p.parse_args();rng=random.Random(a.seed)
    Path('out').mkdir(exist_ok=True); path=Path(f'out/machines-{a.seed}.json')
    if a.require_checkpoint and (not a.resume or not path.is_file()):
        raise SystemExit(f'Missing required checkpoint: {path}')
    data=json.loads(path.read_text()) if a.resume and path.exists() else dict(
      cursor=0, corpus=[[[],True],[[[]],False],[[[1],[-1]],False],[[[1]],True]],
      elite=[],survivors=[],tested=0,wrong=0,budget_exceeded=0,skipped=0,rejections=[])
    if data.get('seed',a.seed)!=a.seed or data.get('shards',a.shards)!=a.shards:
        raise SystemExit('Checkpoint shard identity mismatch')
    data['seed']=a.seed; data['shards']=a.shards
    if data['cursor'] != data['tested']+data['skipped']:
        raise SystemExit('Invalid cursor/counter relationship')
    def tuples(x):
        return tuple(map(tuples,x)) if isinstance(x,list) else x
    if 'rng_state' in data:
        rng.setstate(tuples(data['rng_state']))
    else:
        rng.seed(a.seed+data['cursor']*100003)
    if a.fresh_samples: data['rejections']=[]
    data.setdefault('survivors_total',len(data['survivors']))
    corpus=data['corpus']
    def save():
        data['rng_state']=rng.getstate()
        tmp=path.with_suffix('.tmp');tmp.write_text(json.dumps(data));os.replace(tmp,path)
    for _ in range(a.count):
        i=data['cursor'];data['cursor']+=1
        if i%2==0:
            x=decode((i//2)*a.shards+a.seed)
            if x is None:data['skipped']+=1;continue
        elif data['elite'] and rng.random()<.8:
            parent=rng.choice(data['elite'])[1]
            x=dict(table=[r[:] for r in parent['table']],c=parent['c'],d=parent['d'])
            n=len(x['table'])//9
            x['table'][rng.randrange(n*9)]=random_rule(rng,n)
            if rng.random()<.15:x['c']=rng.randint(1,32);x['d']=rng.randint(0,32)
        else:
            n=rng.randint(1,6)
            x=dict(table=[random_rule(rng,n) for _ in range(n*9)],c=8,d=8)
        data['tested']+=1
        score=0; failure=None
        for f,y in corpus:
            bits=encode(f);v,t=simulate(x['table'],bits,x['c']*len(bits)+x['d'])
            if v!=y:failure=(f,y,v,t);break
            score+=1
        if failure is None:
            for j in range(64):
                f=random_formula(rng);y=sat(f);bits=encode(f)
                v,t=simulate(x['table'],bits,x['c']*len(bits)+x['d'])
                if v!=y:
                    failure=(f,y,v,t);corpus.insert(0,[f,y]);break
                score+=1
        if failure is None:
            data['survivors_total']+=1
            data['survivors'].append(x)
        else:
            f,y,v,t=failure
            data['budget_exceeded' if v is None else 'wrong']+=1
            if len(data['rejections'])<64:data['rejections'].append(dict(candidate=x,formula=f,expected=y,actual=v,steps=t))
        data['elite'].append([score,x]);data['elite'].sort(key=lambda z:z[0],reverse=True)
        del data['elite'][16:]
        if i%500==0:save()
    save()
    print({k:data[k] for k in ('cursor','tested','wrong','budget_exceeded','skipped')}, 'survivors',len(data['survivors']))
if __name__=='__main__':main()
