"""Generate independently checkable finite counterexample certificates.
This is not a universal proof generator yet."""
import json
from pathlib import Path
def b(x): return 'true' if x else 'false'
def main():
    data=json.loads(Path('out/search.json').read_text())
    lines=['import Omega.Spec','namespace Omega.Generated']
    for i,r in enumerate(data['rejected']):
        f=r['formula']
        n=max(abs(x) for c in f for x in c)
        import itertools
        # Explicit finite truth table, independently reduced by Lean.
        formula='['+', '.join('['+', '.join(f'({abs(x)-1}, {b(x>0)})' for x in c)+']' for c in f)+']'
        lines.append(f'def f{i} : Formula := {formula}')
        assignments=[]
        for a in itertools.product((False,True),repeat=n):
            assignments.append('['+', '.join(map(b,a))+']')
        arr='['+', '.join(assignments)+']'
        lines.append(f'theorem cert{i} : ({arr} : List (List Bool)).any (fun a => eval (fun j => a[j]?.getD false) f{i}) = {b(r["expected"])} := by decide')
        lines.append(f'#print axioms cert{i}')
    lines.append('end Omega.Generated')
    Path('Omega/Generated.lean').write_text('\n'.join(lines)+'\n')
if __name__=='__main__': main()
