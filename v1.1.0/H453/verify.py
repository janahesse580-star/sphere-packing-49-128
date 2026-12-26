"""New alternate driver for single-band witnesses.
Reuse the independent angular interpolation. Certify only the two infinite rays
with rigorous Taylor balls instead of complex-root isolation.
"""
from pathlib import Path
import sys,json,time,hashlib
here=Path(__file__).resolve().parent;root=here.parent
sys.path[:0]=[str(root/'H372'),str(root/'H415')]
from bins import assemble,exp_lower,positive_box,x
from foundation import R,transform,price,exact,Poly,arb
from bounded import rays
if not __debug__:raise ValueError('assertions required')
def pars(pairs):
    d=dict(pairs)
    assert len(d)==len(pairs)
    return d
def verify(f):
    t=time.monotonic()
    b=f.read_bytes();h=hashlib.sha256(b).hexdigest()
    w=json.loads(b,object_pairs_hook=pars);n=w['dimension']
    assert type(n)==int and 129<=n<=279 and w['kind']=='algebraic-v1'
    assert set(w)==set('kind dimension s0 linear diagonal laguerre cutoff gegenbauer'.split())
    s=R(w['s0']);a=R(w['linear']);d=R(w['diagonal']);L=R(w['cutoff'])
    assert 0<s and a>0 and d>0 and 1<L and L*L<2
    g=dict(kind='nested-v1',dimension=n,profile=w['gegenbauer'],edges=['1',str(L)],data=[w['gegenbauer']],linear=str(a),diagonal=str(d))
    geo,(H,den,vals)=assemble(g)
    assert len(geo['boxes'])==1 and len(H)==2 and len(vals)==1
    assert H[0]==1 and H[1]==L
    z=exact(w['laguerre'])
    p,q=transform(n,z)
    assert p(0)>0 and q(0)>0
    upper=price(n,s,z,a*a/d)+1
    # The lower dyadic coefficient uses 280 fractional bits. Its integer
    # part grows with s/(2 log 2). Preserve every strict enclosure test.
    from flint import ctx
    prev=ctx.prec
    try:
        ctx.prec=max(704,prev)
        E=exp_lower(s)
    finally:
        ctx.prec=prev
    y=vals[0]
    loc=positive_box(y,1,L)
    gain=positive_box(E(x*x)*y-p(s*x*x)*den,1,L)
    sp=rays(q,0)
    tail=rays(-p,s*L*L)
    trace=dict(n=n,upper_e65=upper,geometry=[geo],spectrum_taylor=sp,tail_taylor=tail,
               matrix51=False,audit=[['1',str(L),loc,gain]],sha256=h,method='Taylor balls on both infinite rays')
    dest=root/f'H372/verified/d{n}'/f.name
    dest.parent.mkdir(exist_ok=True,parents=True)
    body=(json.dumps(trace,indent=1)+'\n').encode('utf8')
    if dest.exists():
        old=json.loads(dest.read_bytes())
        assert old==json.loads(body)
    else:dest.write_bytes(body)
    print('ALTERNATE',n,upper,sp,tail,round(time.monotonic()-t,2),flush=True)
if __name__=='__main__':
    import traceback
    bad=[]
    for name in sys.argv[1:]:
        try:verify(Path(name))
        except Exception as e:
            traceback.print_exc(limit=4)
            print('FAILED',name,repr(e)[:136],flush=True)
            bad.append(name)
    if bad:raise SystemExit(str(bad))
