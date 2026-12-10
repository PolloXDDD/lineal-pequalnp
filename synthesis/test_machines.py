import itertools, unittest
from machines import encode, simulate, decode, unpair
from cegis import sat

def parse(bits):
    i=0
    def take():
        nonlocal i
        b=bits[i];i+=1;return b
    f=[]
    while take():
        c=[]
        while take():
            sign=take();k=0
            while take():k+=1
            assert k>0
            n=sum(take()<<j for j in range(k))+1
            c.append(n if sign else -n)
        f.append(c)
    assert i==len(bits)
    return f

class Tests(unittest.TestCase):
    def test_encoding(self):
        clauses=[[]]+[[x] for x in [-2,-1,1,2,10000]]+[[1,-2,3]]
        seen=set()
        for n in range(4):
            for cs in itertools.product(clauses,repeat=n):
                f=list(cs);b=encode(f)
                self.assertEqual(parse(b),f)
                self.assertNotIn(tuple(b),seen)
                seen.add(tuple(b))
    def test_machine(self):
        for state in (0,1,2):
            t=[[state,2,2,0,0] for _ in range(9)]
            self.assertEqual(simulate(t,[0],3),(bool(state),1) if state<2 else (None,3))
    def test_decode(self):
        for i in range(10000):
            x=decode(i)
            if x is not None:
                n=len(x['table'])//9
                for r in x['table']:
                    self.assertTrue(0<=r[0]<n+2 and 0<=r[1]<3 and 0<=r[2]<3 and -1<=r[3]<=1 and -1<=r[4]<=1)
    def test_oracle(self):
        self.assertTrue(sat([]))
        self.assertFalse(sat([[]]))
        self.assertFalse(sat([[1],[-1]]))
if __name__=='__main__':unittest.main()
