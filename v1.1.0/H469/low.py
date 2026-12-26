"""Independent rational energy check and comparison for improvements to v1.0.0."""
from pathlib import Path
from fractions import Fraction as F
import argparse,csv,hashlib,json,sys,io,subprocess,os

here=Path(__file__).resolve().parent
root=here.parent
old=root.parent
sys.path.insert(0,str(root/'H370'))
from compare import cell,unique
if not __debug__:raise RuntimeError('Enable assertions.')
sys.set_int_max_str_digits(0)
def read(p):return json.loads(p.read_bytes(),object_pairs_hook=unique)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def enc(p):return p.relative_to(root).as_posix()
def form(M,v):
    # Exact Gaussian elimination, followed by independent residual checks.
    n=len(v)
    assert len(M)==n and all(len(x)==n for x in M)
    a=[[*row,t]for row,t in zip(M,v)]
    for i in range(n):
        assert a[i][i]>0
        a[i]=[t/a[i][i] for t in a[i]]
        for j in range(n):
            if j!=i:
                a[j]=[t-a[j][i]*r for t,r in zip(a[j],a[i])]
    sol=[r[-1]for r in a]
    dot=lambda x:sum(y*z for y,z in zip(x,sol))
    assert list(map(dot,M))==v
    return dot(v)
def charge(w):
    total=F(0)
    for p in w['parts']:
        b=F(p['diagonal'])
        assert b>0
        v=list(map(F,p['origin']))
        if p['kind']=='matrix51':
            ang=old/'proof/angular.json'
            assert sha(ang)=='7cc4d663094d2aee4eaca84704a08502f5aa751a1cca26f523672b65711c9395'
            q=read(ang)
            rd=read(old/'proof/radial.json')
            den,a,c,d,e,f,g=q['blocks'][0]
            M=[[F(y,den) for y in x]for x in [[a,c,d],[c,e,f],[d,f,g]]]
            t,*u=rd['seed']
            scale=form(M,[F(z,t)*F(rd['shrink'])/F(q['q']) for z in u])
            assert scale>0 and w['dimension']==51
            total+=scale*form(M,v)/b
        else:
            assert p['kind']=='nested-v1'
            idx=lambda i,j:max(i,j)*(max(i,j)+1)//2+min(i,j)
            k=len(p['edges'])-1
            M=[[F(p['data'][idx(i,j)][0])for i in range(k)]for j in range(k)]
            total+=form(M,v)/b
    return total
def audit(file,replay=False):
    path=(root/file).resolve()
    assert enc(path)==file
    w=read(path)
    n=w['dimension']
    assert type(n)==int and 49<=n<=128
    parts=w.get('parts',[w])
    free=w['kind']=='free-origin-v1'
    if free:
        refs=[path.with_suffix(s)for s in ('.a','.b')]
        actions=[('H466/check.py',s,file)for s in ('a','b')]
        cost=charge(w)
        U=cell(dict(w,C=str(cost)))+1
    elif n==51:
        assert w['kind']=='sum-v1'
        refs=[path.with_suffix(s)for s in ('.first','.second')]
        actions=[('H463/audit.py',file,s)for s in ('first','second')]
        U=cell(w)+1
    else:
        assert w['kind'] in ('nested-v1','sum-v1')
        refs=[path.with_suffix('.passed'),root/f'H372/verified/d{n}'/path.name]
        actions=[(s,file)for s in ('H374/examine.py','H372/check.py')]
        U=cell(w)+1
    if replay:
        for action in actions:
            print('PROVE',n,*action,flush=True)
            subprocess.run([sys.executable,'-B','-X','utf8','-u',*action],cwd=root,check=True)
    a,b=map(read,refs)
    assert a['n']==b['n']==n and a['sha256']==b['sha256']==sha(path)
    assert a['upper_e65']==b['upper_e65']==U
    if free:assert cost==F(a['fee'])==F(b['fee'])
    assert a['matrix51']==b['matrix51']==(n==51)
    if n==51:assert b['matrix_audit']['visits']>0
    shells=[len(p['edges'])-1 for p in parts if p['kind']=='nested-v1']
    faces=[1+3*m*(m-1)for m in shells]
    assert [len(r['surfaces'])for r in a['shapes']]==faces
    assert [len(r['boxes'])for r in b['geometry']]==faces
    assert a['segments'] and b['audit'] and len(a['segments'])==len(b['audit'])
    prev=old/f'witness/d{n}.json'
    j=old/f'price/d{n}.json'
    row=list(csv.DictReader((old/'bounds.csv').read_text('utf8').splitlines()))[n-49]
    assert sha(prev)==row['sha256'] and n==int(row['n'])
    L=cell(read(prev))
    J=cell(read(j))
    assert L+1==int(row['upper_e65']) and J==int(row['public_lower_e65']) and 0<U<L<J
    r=(L-U)*10**24//L
    assert 0<r*L<=(L-U)*10**24<(r+1)*L
    return dict(n=n,method='free-origin' if free else 'direct-sum' if n==51 else 'nested',
        file=file,shells='+'.join(map(str,shells)),faces='+'.join(map(str,faces)),
        public_lower_e65=L,upper_e65=U,reduction_fraction_floor_e24=r,
        sha256=sha(path),source='../price/'+j.name,source_sha256=sha(j),
        proof_A=enc(refs[0]),proof_A_sha256=sha(refs[0]),proof_B=enc(refs[1]),proof_B_sha256=sha(refs[1]),
        external_lower_e65=J,v1_sha256=sha(prev),degree=len(w['laguerre'])-1)
def encode(rows):
    stream=io.StringIO()
    writer=csv.DictWriter(stream,fieldnames=list(rows[0]),lineterminator='\n')
    writer.writeheader()
    writer.writerows(rows)
    return stream.getvalue().encode('ascii')
def check(f,ns=(),replay=False):
    data=read(f)
    assert len(set(data))==len(data)
    table=[]
    for file in data:
        if ns and read(root/file)['dimension']not in ns:continue
        table.append(audit(file,replay))
    assert not ns or set(ns)==set(r['n']for r in table)
    if not ns:assert encode(table)==f.with_suffix('.csv').read_bytes()
    else:
        t=list(csv.DictReader(f.with_suffix('.csv').read_text('ascii').splitlines()))
        assert [r for r in t if int(r['n'])in ns]==[{k:str(v) for k,v in r.items()}for r in table]
    print('PASS',len(table),'low-dimensional witnesses', 'full replay' if replay else 'archived receipts and exact prices',flush=True)
    return table
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('chosen',type=Path)
    p.add_argument('--only',nargs='+',type=int,default=[])
    p.add_argument('--replay',action='store_true')
    v=p.parse_args()
    check(v.chosen,v.only,v.replay)
