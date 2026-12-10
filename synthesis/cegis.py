"""Bounded CEGIS over a small grammar of assignment heuristics.
Survival is empirical only; no claim of linear bit complexity."""
import argparse, itertools, json, random
from pathlib import Path

def sat(f):
    n = max((abs(x) for c in f for x in c), default=0)
    return any(all(any(a[abs(x)-1] == (x>0) for x in c) for c in f)
               for a in itertools.product((False,True), repeat=n))

def candidate(f, p):
    mode, tie, reverse = p
    scores = {}
    for c in f:
        for x in c:
            v = abs(x)
            scores[v] = scores.get(v,0) + (1 if x>0 else -1)
    def value(x):
        s = scores[abs(x)]
        a = (s>0 if s else tie) if mode else tie
        return (a != reverse) == (x>0)
    return all(any(value(x) for x in c) for c in f)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--rounds',type=int,default=1000)
    ap.add_argument('--seed',type=int,default=0)
    args=ap.parse_args()
    rng=random.Random(args.seed)
    pool=list(itertools.product(range(2),(False,True),(False,True)))
    rejected=[]
    corpus=[]
    for i in range(args.rounds):
        if not pool: break
        n=rng.randint(1,6)
        f=[[rng.choice((-1,1))*rng.randint(1,n) for _ in range(3)]
           for _ in range(rng.randint(1,20))]
        expected=sat(f)
        bad=[p for p in pool if candidate(f,p)!=expected]
        if bad:
            corpus.append(f)
            for p in bad:
                rejected.append(dict(candidate=p,formula=f,expected=expected))
                pool.remove(p)
    Path('out').mkdir(exist_ok=True)
    Path('out/search.json').write_text(json.dumps(dict(survivors=pool,rejected=rejected,corpus=corpus),indent=2))
    print('survivors',len(pool),'rejected',len(rejected))
if __name__=='__main__': main()
