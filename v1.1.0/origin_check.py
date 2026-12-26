"""Exact determinant audit of every free-origin block, including the 51-dimensional matrix."""
from pathlib import Path
import hashlib,json,csv,sys,math,itertools
from fractions import Fraction as Q
root=Path(__file__).resolve().parent
base=root.parent
if not __debug__:raise RuntimeError("Enable assertions")
sys.set_int_max_str_digits(0)
def read(path):return json.loads(path.read_bytes())
def det(M):
    k=len(M)
    assert k in (1,2,3,4)and all(len(a)==k for a in M)
    def term(p):
        parity=sum(x>y for i,x in enumerate(p)for y in p[i+1:])
        return (-1)**parity*math.prod(M[i][j]for i,j in enumerate(p))
    return sum(map(term,itertools.permutations(range(k))))
def amount(M,v):
    # det [[0,v^t],[v,M]]=-det(M) v^t M^(-1) v.
    assert all(det([t[:j] for t in M[:j]])>0 for j in range(1,len(M)+1))
    return -det([[Q(),*v]]+[[y,*r]for y,r in zip(v,M,strict=True)])/det(M)
def constant(p):
    if p['kind']=='matrix51':
        g=read(base/'proof/angular.json')
        w=read(base/'proof/radial.json')
        l,a,b,c,d,e,f=g['blocks'][0]
        M=[[Q(y,l)for y in row]for row in [[a,b,c],[b,d,e],[c,e,f]]]
        h,*q=w['seed']
        z=[Q(y,h)*Q(w['shrink'])/Q(g['q']) for y in q]
        S=amount(M,z)
        assert S>0
        return [[y/S for y in row]for row in M],[-y/S for y in z]
    assert p['kind']=='nested-v1'
    k=len(p['edges'])-1
    assert k==3
    diag=lambda i,j:max(i,j)*(max(i,j)+1)//2+min(i,j)
    M=[[Q(p['data'][diag(i,j)][0])for j in range(k)]for i in range(k)]
    return M,M[0]
def verify(x):
    f=root/x['file'];w=read(f)
    assert hashlib.sha256(f.read_bytes()).hexdigest()==x['sha256']
    total=Q()
    for p in w['parts']:
        M,old=constant(p);d=Q(p['diagonal'])
        v=list(map(Q,p['origin']))
        assert amount(M,old)==1
        proj=(amount(M,[a+b for a,b in zip(v,old)])-amount(M,v)-1)/2
        excess=amount(M,v)-proj**2
        assert excess==amount(M,[a-proj*b for a,b in zip(v,old)]) and excess>=0
        W=amount(M,v)/d
        G=[[W,*[-a for a in v]]]+[[-a,*[d*y for y in row]]for a,row in zip(v,M,strict=True)]
        assert det(G)==0 and W>0 and d>0
        G[0][0]-=Q(1,10**65)
        assert det(G)==-d**3*det(M)/10**65<0
        if excess:
            G[0][0]=proj**2/d
            assert det(G)==-excess*d**2*det(M)<0
        print('CHECK',w['dimension'],p['kind'],'non-collinear',bool(excess),'minimal charge',flush=True)
        total+=W
    for field in ['proof_A','proof_B']:
        r=read(root/x[field])
        assert r['sha256']==x['sha256']and Q(r['fee'])==total
    return len(w['parts'])
if __name__=='__main__':
    rows=[x for f in ('low.csv','alternatives.csv')for x in csv.DictReader((root/f).read_text().splitlines())if x['method']=='free-origin']
    assert sorted(int(x['n'])for x in rows)==[51,55,72,97,119]
    print('PASS',sum(map(verify,rows)),'components for five free-origin certificates')
