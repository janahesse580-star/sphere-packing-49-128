"""Join rigorous proofs for the fixed public target without reading any floating-point price.
By default check the precomputed receipts. Use --replay to regenerate both proofs.
"""
from pathlib import Path
import sys,os,csv,json,hashlib,argparse,subprocess,importlib.util
here=Path(__file__).resolve().parent;root=here.parent
if not __debug__:raise RuntimeError('Assertions are required')
def module(path,name):
    spec=importlib.util.spec_from_file_location(name,root/path)
    obj=importlib.util.module_from_spec(spec);spec.loader.exec_module(obj)
    return obj
sys.path.insert(0,str(root/'H414'))
band=module('H430/seal.py','strict_bands')
motion=module('H423/close.py','strict_motion')

def enc(p):return p.relative_to(root).as_posix()
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def doc(p):return json.loads(p.read_bytes(),object_pairs_hook=band.regular.unique)
def pin(n):
    assert type(n)==int and 129<=n<=279
    f=(root/('H359/intake'if n==129 else ('H370/price'if n<=160 else 'H414/price')))/f'd{n}.json'
    assert doc(f)['dimension']==n
    return f
def deps(n,type_,p):
    if type_=='motion':
        assert n>160
        return [p.with_suffix('.alpha'),p.with_suffix('.beta')],[('H423/checkA.py',enc(p)),('H423/checkB.py',enc(p))]
    r=[p.with_suffix('.passed'),root/f'H372/verified/d{n}'/p.name]
    if type_=='combined':
        alt = 'H453/verify.py' if enc(p).startswith(('H456/','H457/')) or (enc(p).startswith('H450/') and n>=183) else 'H421/verify.py'
        return r,[('H430/front.py',enc(p)),(alt,enc(p))]
    assert type_=='compact' and n<=160
    a='H371/exact.py' if doc(p)['kind']=='algebraic-v1' else 'H374/examine.py'
    return r,[(a,enc(p)),('H372/check.py',enc(p))]
def verify(n,type_,file,rerun=False):
    p=(root/file).resolve()
    assert enc(p)==file and doc(p)['dimension']==n
    refs,actions=deps(n,type_,p)
    if rerun:
        for a in actions:
            print('PROVE',n,*a,flush=True)
            subprocess.run([sys.executable,'-B','-X','utf8','-u',*a],cwd=root,check=True,env={**os.environ,'OPENBLAS_NUM_THREADS':'1'})
    old=(band.paid if n<161 else band.regular).raw(n)
    x=doc(refs[0]);y=doc(refs[1])
    assert x['n']==y['n']==n
    shells=faces=0
    if type_=='motion':
        t=motion.record(p)
        assert t['old_floor_e65']==old
        price=t['upper_e65']
    else:
        t=band.attach(p)if type_=='combined'else band.paid.compare(p)
        assert old==t['public_lower_e65'] and n==t['n']
        price=t['upper_e65']
        w=doc(p)
        if w['kind']=='algebraic-v1':shells=1
        elif w['kind']=='joint-v1':shells=2
        else:
            assert w['kind']=='nested-v1'
            shells=len(w['edges'])-1
        assert shells>=1
        faces=1+3*shells*(shells-1)
        assert len(y['geometry'])==1 and len(y['geometry'][0]['boxes'])==faces
        if shells>1:
            assert len(x['shapes'])==1 and len(x['shapes'][0]['surfaces'])==faces
        else:
            assert x['shape']['size']>0 and x['radial']['pair'][0]>0
    assert 0<price<old and x['upper_e65']==y['upper_e65']==price
    assert x['sha256']==y['sha256']==digest(p)
    rate=(old-price)*10**24//old
    assert rate>0 and rate*old<=(old-price)*10**24<(rate+1)*old
    return dict(n=n,method=type_,file=file,shells=shells,faces=faces,public_lower_e65=old,upper_e65=price,
        reduction_fraction_floor_e24=rate,sha256=digest(p),source=enc(pin(n)),source_sha256=digest(pin(n)),
        proof_A=enc(refs[0]),proof_A_sha256=digest(refs[0]),proof_B=enc(refs[1]),proof_B_sha256=digest(refs[1]))
def output(rows):
    from io import StringIO
    f=StringIO()
    t=csv.DictWriter(f,fieldnames=list(rows[0]),lineterminator='\n')
    t.writeheader();t.writerows(rows)
    return f.getvalue().encode()
def check(chosen,orders,rerun):
    spec=doc(chosen)
    assert spec['repo']=='https://github.com/JUrban/sp2' and spec['commit']=='fcd7f658e7b1b15bf1811608e59fe8775300dc1a'
    arr=spec['selected']
    assert [t[0]for t in arr]==list(range(129,spec['through']+1))
    assert set(orders)<=set(t[0] for t in arr)
    data=[]
    for n,kind,file in arr:
        if orders and n not in orders:continue
        data.append(verify(n,kind,file,rerun))
    tab=chosen.with_suffix('.csv')
    if not orders:
        assert output(data)==tab.read_bytes()
    else:
        with tab.open('r',encoding='utf8')as f:rows=list(csv.DictReader(f))
        assert [r for r in rows if int(r['n'])in orders]==[{k:str(v)for k,v in r.items()} for r in data]
    for best in (min,max):
        d=best(data,key=lambda r:r['reduction_fraction_floor_e24'])
        print(best.__name__,d['n'],d['reduction_fraction_floor_e24'])
    print('PASS',len(data),'witnesses','full replay'if rerun else'archived receipt and endpoint check',digest(tab),flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('chosen',type=Path)
    p.add_argument('--only',type=int,nargs='+',default=[])
    p.add_argument('--replay',action='store_true')
    v=p.parse_args()
    check(v.chosen,v.only,v.replay)
