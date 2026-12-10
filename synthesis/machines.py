"""Bounded enumeration of two-tape machines, with adaptive counterexamples.
Encoding: unary variable index, sign, clause delimiter, all binary.
No survivor is a theorem."""
import argparse,itertools,json,random
from pathlib import Path
from cegis import sat

def encode(f):
    return [1]+[b for c in f for x in c for b in ([1]*abs(x)+[0,int(x>0)])+[0]]+[0]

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

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--seed',type=int,default=0)
    p.add_argument('--count',type=int,default=2000)
    p.add_argument('--states',type=int,default=2)
    a=p.parse_args();rng=random.Random(a.seed)
    corpus=[([],True),([[]],False),([[1],[-1]],False),([[1]],True)]
    survivors=[]; rejected=0; timeout=0
    for i in range(a.count):
        table=[[rng.randrange(a.states+2),rng.randrange(3),rng.randrange(3),rng.randint(-1,1),rng.randint(-1,1)] for _ in range(a.states*9)]
        def check(f,y):
            bits=encode(f);v,t=simulate(table,bits,8*len(bits)+8)
            return v==y,v
        for f,y in corpus:
            ok,v=check(f,y)
            if not ok:break
        else:
            for _ in range(30):
                n=rng.randint(1,5)
                f=[[rng.choice([-1,1])*rng.randint(1,n) for _ in range(rng.randint(1,3))] for _ in range(rng.randint(0,12))]
                y=sat(f);ok,v=check(f,y)
                if not ok:
                    corpus.append((f,y));break
            else:
                survivors.append(table);continue
        rejected+=1;timeout+=v is None
    Path('out').mkdir(exist_ok=True)
    Path(f'out/machines-{a.seed}.json').write_text(json.dumps(dict(seed=a.seed,states=a.states,rejected=rejected,timeouts=timeout,survivors=survivors,corpus=corpus),indent=2))
if __name__=='__main__':main()
