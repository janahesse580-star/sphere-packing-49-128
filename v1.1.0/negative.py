"""Small falsification tests. These supplement the domain proofs, they do not replace them."""
from pathlib import Path
from fractions import Fraction as F
import copy,sys,json,csv
here=Path(__file__).resolve().parent
if not __debug__:raise RuntimeError('Use Python with assertions.')
sys.path[:0]=[str(here/'H466'),str(here/'H469'),str(here/'H372')]
import freeA as A
import freeB as B
import low
import tables
def reject(label,action):
    try:action()
    except AssertionError:
        print('REJECTED',label)
        return
    raise ValueError('Accepted invalid case '+label)
rows={int(t['n']):t for t in tables.table(here/'bounds.csv')}
w=low.read(here/rows[97]['file'])
assert w['kind']=='free-origin-v1'
L=int(rows[97]['upper_e65'])-1
tables.bracket(w,L)
reject('one unit of false tightening',lambda:tables.bracket(w,L-1))
false=copy.deepcopy(w)
for p in false['parts']:
    p['origin']=['0']*len(p['origin'])
reject('unpaid constant component',lambda:tables.bracket(false,L))
for n in [51,164,190,279]:
    obj=low.read(here/rows[n]['file'])
    reject('false integer endpoint d'+str(n),lambda:tables.bracket(obj,int(rows[n]['upper_e65'])-2))
# A singular constant block can pass semidefiniteness but cannot be inverted.
z=A.Q(1)
reject('singular A',lambda:A.fee([z,z],z,A.Matrix([[1,1],[1,1]])))
reject('singular B',lambda:B.energy([[z,z],[z,z]],[z,z]))
bad=[[z,z,z],[2*z,z,z],[z,z,z]]
reject('indefinite harmonic A',lambda:A.positive_semidefinite(2,bad))
reject('indefinite harmonic B',lambda:B.gram(2,bad))
# Nonnegative at both ends but negative in the middle.
p=A.P([3,-16,16])
assert p(0)>0 and p(1)>0 and p(z/2)<0
reject('interior negative A',lambda:A.positive(p,0,1))
reject('interior negative B',lambda:B.positive_box(p,0,1))
reject('duplicate field',lambda:json.loads('{"s0":1,"s0":2}',object_pairs_hook=A.unique))
for n in [51,97,119]:
    row=rows[n];u=low.read(here/row['file'])
    if u['kind']!='free-origin-v1':continue
    for part in u['parts']:
        v=[F(x)for x in part['origin']]
        d=F(part['diagonal'])
        if part['kind']=='matrix51':continue
        k=len(v)
        idx=lambda i,j:max(i,j)*(max(i,j)+1)//2+min(i,j)
        M=[[F(part['data'][idx(i,j)][0])for j in range(k)]for i in range(k)]
        W=low.form(M,v)/d
        # The Schur complement of the enlarged Gram matrix vanishes exactly.
        a=[[W,*[-x for x in v]]]+[[-v[i],*[d*t for t in M[i]]]for i in range(k)]
        Q=lambda t:A.Q(t.numerator,t.denominator)
        g=A.Matrix([list(map(Q,b)) for b in a])
        assert g.det()==0
        g[0,0]-=A.Q(1,10**65)
        assert g.det()<0
        print('PASS exact Schur complement and one-unit fee perturbation',n,k)
print('PASS negative controls')
