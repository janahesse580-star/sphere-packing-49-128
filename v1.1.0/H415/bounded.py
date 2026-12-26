"""An independent interval proof of strict positivity. Only non-straddling ball comparisons pass."""
from flint import arb_poly,arb,ctx,fmpq,fmpz_poly
from time import monotonic
def interior(f,a,R,precision,verbose=False):
    # Terms a_j of a Taylor polynomial on |t| <= 1. Either the constant
    # dominates the sum of all other terms, or after discarding the tail
    # we have a quadratic with strictly negative discriminant.
    assert a>=0 and R>a and f.degree()>=2
    old=ctx.prec
    try:
        ctx.prec=precision
        t=monotonic()
        N=f.degree()
        F=arb_poly(f.numer().coeffs())
        right=arb_poly([arb(1)/2,arb(1)/2])
        left=arb_poly([-arb(1)/2,arb(1)/2])
        tiny=arb(0)
        done=[0,0,0]
        # Dropping the high-order terms enlarges the constant coefficient by a ball
        # containing them throughout [-1,1]. Child transformations preserve inclusion.
        lengths=(108,76,56,44,36,32,26,20,17,15,12,11,10,9,8,8,8,7,7,7,6,6)
        width=32
        l=a
        stack=[]
        while l<R:
            b=min((int((l/width).__floor__())+1)*width,R)
            assert l<b
            G=F(arb_poly([arb(l+b)/2,arb(b-l)/2]))
            assert G.degree()==N
            stack.append((G,0))
            while stack:
                g,depth=stack.pop()
                assert depth<38,('precision or sign failure',l,b,precision)
                if not g[0]>0:raise ArithmeticError(('midpoint',l,b,precision,depth))
                B=g.coeffs()
                tail=sum(map(abs,B[3:]),tiny)
                u,v,w=B[:3]
                if u>abs(v)+abs(w)+tail:done[0]+=1
                elif 4*u*(w-tail)>v*v:done[1]+=1
                else:
                    m=lengths[min(len(lengths)-1,depth)]
                    if len(B)>m:
                        cap=sum(map(abs,B[m:]),tiny)
                        B[0]+=arb(0,cap)
                        g=arb_poly(B[:m])
                    stack.append((g(left),depth+1))
                    stack.append((g(right),depth+1))
                    continue
                done[2]=max(done[2],depth)
            l=fmpq(b)
            if verbose and b%256==0:print('PART',b,done,round(monotonic()-t,2),flush=True)
        return done
    finally:ctx.prec=old
def rays(f,a,verbose=False):
    assert f(a)>0 and f.leading_coefficient()>0
    R=2048
    while True:
        T=f.numer()(fmpz_poly([R,1]))
        if T[0]>0 and min(T.coeffs())>=0:break
        R*=2
        assert R<=16384
    if verbose:print('RAY',R,flush=True)
    for prec in (1096,1632):
        try:return [R,prec]+interior(f,fmpq(a),R,prec,verbose)
        except (ArithmeticError,AssertionError)as e:
            if verbose:print('RETRY',repr(e)[:110],flush=True)
    from intervals import rays as full
    return ['full']+full(f,a,verbose)
if __name__=='__main__':
    import sys,json
    from pathlib import Path
    here=Path(__file__).resolve().parent
    sys.path.insert(0,str(here.parent/'H372'))
    from foundation import transform
    for k in sys.argv[1:]:
        w=json.loads((here.parent/f'H414/price/d{k}.json').read_bytes())
        t=monotonic()
        p,q=transform(int(k),list(map(fmpq,w['laguerre'])))
        print('PHYS',rays(-p,fmpq(w['s0']),True),round(monotonic()-t,2),flush=True)
        print('FREQ',rays(q,0,True),round(monotonic()-t,2),flush=True)
