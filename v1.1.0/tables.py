"""Audit the integer brackets and render both public tables, with no floating-point arithmetic."""
from pathlib import Path
from fractions import Fraction as Q
import csv,sys,json,hashlib,io,math,argparse
if not __debug__:raise RuntimeError('Run without -O.')
sys.set_int_max_str_digits(0)
here=Path(__file__).resolve().parent
base=here.parent
sys.path.insert(0,str(here/'H469'))
from low import charge, read, sha, encode
D=10**65
def atan(d):
    p=Q(1,d)
    s=Q()
    for k in range(100):
        s+=p/(2*k+1)
        p*=-Q(1,d*d)
    return s,s+p/201
# 2 atan(1/3)+atan(1/7) = pi/4 by the tangent addition law.
p,q=atan(3)
r,t=atan(7)
lo,hi=4*(2*p+r),4*(2*q+t)
assert 3<lo<hi<4 and hi-lo<Q(1,10**92)
def bracket(w,L):
    n=w['dimension']
    assert type(n)==int and L>0
    weights=[Q(x)for x in w['laguerre']]
    spectral=Q(0)
    for z in weights[::-1]:spectral=z-spectral
    if w.get('kind')=='free-origin-v1':
        fee=charge(w)
    elif 'C'in w:
        fee=Q(w['C'])
    else:
        fee=sum(Q(p['linear'])**2/Q(p['diagonal']) for p in w.get('parts',[w]))
    assert spectral>0 and fee>=0 and sum(weights)>0 and Q(w['s0'])>0
    a=D*(sum(weights)+fee)/spectral
    for j in range(n,0,-2):
        a*=Q(2,j)
    x=a*a*(Q(w['s0'])/8)**n
    z0,z1=(lo,hi)if n%2 else (1,1)
    assert L*L*z1<x<(L+1)*(L+1)*z0,('cell',n,L)
    return weights
def same_ray(a,b):
    return len(a)==len(b)and all(x*sum_b==y*sum_a for sum_a,sum_b in [(sum(a),sum(b))] for x,y in zip(a,b))
def floor_pct(L,U):
    assert L>U>0
    q,remainder=divmod((L-U)*10**24,L)
    assert 0<=remainder<L
    return f'{q//10**22}.{q%10**22:022d}'
def strict_decimal(U,k=14):
    assert U>0
    x=str(U); shift=len(x)-k
    if shift<0:
        return "0."+str(U).zfill(65)
    p=10**shift
    t=(U+p-1)//p
    v=str(t)
    s=v[0]+'.'+v[1:]+'e'+str(shift+len(v)-1-65)
    assert Q(s)*D>=U
    return s
def table(p):
    return list(csv.DictReader(p.read_text('utf8').splitlines()))
def make():
    external=table(here/'comparison-display.csv')
    kr={int(t['n']):t['kravatskiy_display'] for t in external}
    assert list(kr)==list(range(49,97))
    hist=table(base/'bounds.csv')
    work=table(here/'low.csv')+table(here/'high.csv')
    alt=table(here/'alternatives.csv')
    pick={int(t['n']):t for t in work}
    assert list(pick)==[51,55,64,68,72,73,*range(97,104),119,*range(129,280)]
    assert len(pick)==len(work)
    for r in alt:
        n=int(r['n'])
        assert n<=128 and int(r['upper_e65'])>=int(pick[n]['upper_e65'])
        bracket(read(here/r['file']),int(r['upper_e65'])-1)
    rows=[]
    all_rows=[]
    for n in range(49,280):
        record=pick.get(n)
        y=hist[n-49] if n<=128 else None
        if y:
            assert int(y['n'])==n
            f=base/f'witness/d{n}.json'
            assert sha(f)==y['sha256']
            old=int(y['upper_e65'])-1
            ref=bracket(read(f),old)
            source=base/f'price/d{n}.json'
            J=int(y['public_lower_e65'])
            assert old+1<J
        else:
            source=here/record['source']
            J=int(record['public_lower_e65'])
            old=None
        external_object=read(source)
        assert external_object['dimension']==n
        prior=bracket(external_object,J)
        if record:
            assert sha(source)==record['source_sha256']
            L=int(record['public_lower_e65'])
            U=int(record['upper_e65'])
            assert L==(old if y else J) and 0<U<L
            obj=read(here/record['file'])
            assert obj['dimension']==n
            new=bracket(obj,U-1)
            # A change of normalization alone would leave this ray invariant.
            if same_ray(new,ref if y else prior):
                assert n in (150,152,153,155,156,157)
                assert not y and prior==new and Q(external_object["s0"])==Q(obj["s0"])
                assert 0<Q(obj["linear"])**2/Q(obj["diagonal"])<Q(external_object['C'])
                change="kernel-profile"
            else:
                change="radial" if record['method']=='motion' else "radial-and-kernel" if record["method"]=='combined' else "radial-with-kernel"
            assert int(record['reduction_fraction_floor_e24'])==(L-U)*10**24//L
            for name in ['file','proof_A','proof_B']:
                assert sha(here/record[name])==record['sha256'if name=='file'else name+'_sha256']
            data=dict(n=n,block='v1-improvement' if y else '129-196' if n<=196 else 'extension',
                  upper_decimal_rounded_up=strict_decimal(U),upper_e65=U,
                  reference='v1.0.0' if y else 'sp2-a18',reference_lower_e65=L,
                  strict_gap_e65=L-U,pct_reduction_floor=floor_pct(L,U),
                  v1_lower_e65=old if y else '',v1_upper_e65=old+1 if y else '',
                  v1_sha256=y['sha256'] if y else '',
                  a18_lower_e65=J,a18_upper_e65=J+1,a18_gap_e65=J-U,
                  a18_pct_reduction_floor=floor_pct(J,U),
                  kravatskiy_display_only=kr.get(n,''),method=record['method'],
                  degree=len(new)-1,shells=record['shells'],matrix51=int(n==51),faces=record['faces'],
                  change=change,status='A+B',lean_for_new_endpoint='no')
            for k in ['file','sha256','source','source_sha256','proof_A','proof_A_sha256','proof_B','proof_B_sha256']:
                data[k]=record[k]
            rows.append(data)
        else:
            U=old+1
        if n in kr:assert Q(kr[n])*D>U
        all_rows.append(dict(n=n,status='improved-v1' if record and y else 'first-here' if record else 'unchanged-v1',
            selected_upper_e65=U,prior_v1_upper_e65=old+1 if y else '',
            a18_lower_e65=J,kravatskiy_display_only=kr.get(n,''),
            selected_file=record['file'] if record else '../witness/d'+str(n)+'.json'))
    return rows,all_rows
def check(write=False):
    rows,all_rows=make()
    for fn,arr in [('bounds.csv',rows),('coverage.csv',all_rows),('extension.csv',[r for r in rows if r['n']>196])]:
        data=encode(arr)
        f=here/fn
        if write and not f.exists():f.write_bytes(data)
        assert f.read_bytes()==data
        print('PASS',fn,len(arr),sha(f),flush=True)
    for k in ['v1-improvement','129-196','extension']:
        part=[r for r in rows if r['block']==k]
        stats=sorted((Q(r['pct_reduction_floor']),r['n'],r['pct_reduction_floor'])for r in part)
        print(k,len(part),stats[0][1:],stats[-1][1:])
    return rows
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--write-new',action='store_true',help='write only missing output tables')
    check(p.parse_args().write_new)
