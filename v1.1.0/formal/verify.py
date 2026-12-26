"""Check source hashes, dependencies, target formulas and prior Lean compiler output.
For a fresh kernel check, run the compiler and leanchecker as described in README.md.
"""
from pathlib import Path
import hashlib,json,sys,re,csv
if not __debug__:raise RuntimeError("Run without -O")
here=Path(__file__).resolve().parent
base=here.parents[1]
public=base/'formal'
sys.path.insert(0,str(public))
import rebuild
def sha(b):return hashlib.sha256(b).hexdigest()
def verify():
    graph,first=rebuild.scan(True)
    archive=json.loads((here/'records.json').read_bytes())
    entries=archive['sources']
    assert set(entries)=={p.stem for p in (here/'src').glob('*.lean')}
    locked=(public/'lake-manifest.json').read_bytes()+b'\0'+(public/'lean-toolchain').read_bytes()
    for m in ('Mathlib.Analysis.Real.Sqrt','Mathlib.Tactic.FieldSimp','Mathlib.Tactic.Linarith','Mathlib.Tactic.Positivity','Mathlib.Tactic.Ring','Mathlib.Tactic.GCongr'):
        assert m not in graph
        graph[m]=[]
        first[m]={'sha256':sha(locked+b'\0'+m.encode())}
    checked={}
    def visit(k,stack=()):
        if k in graph:return first[k]['sha256']
        if k in checked:return checked[k]
        assert k not in stack
        rec=entries[k]
        src=(here/'src'/(k+'.lean')).read_bytes()
        assert rec['source']==sha(src)
        text=src.decode('utf8')
        assert not rebuild.disallowed.search(text)
        deps=rebuild.dep_re.findall(text)
        assert deps==rec['imports']
        tag=sha(src+b'\0'+''.join(visit(v,stack+(k,)) for v in deps).encode())
        assert tag==rec['build_stamp']
        raw=rec['compiler_output'].encode()
        assert sha(raw)==rec['log']
        assert rec['original_stamp']==tag+' '+rec['object_sha256']+' '+rec['log']
        assert not re.search(r'error:|warning:|sorryAx',rec['compiler_output'])
        for axioms in re.findall(r"depends on axioms: \[([^]]*)\]",rec['compiler_output']):
            assert set(axioms.split(', '))<=rebuild.allowed
        checked[k]=tag
        return tag
    old=list(csv.DictReader((base/'bounds.csv').read_text('utf8').splitlines()))
    targets=list(csv.DictReader((here/'targets.csv').read_text('utf8').splitlines()))
    new={int(r['n']):r for r in csv.DictReader((here.parent/'bounds.csv').read_text('utf8').splitlines())}
    assert [int(t['n']) for t in targets]==archive['dimensions']
    for t in targets:
        n=int(t['n']);k=f'Sharp{n}'
        assert k==t['module']
        r=old[n-49]
        assert r['n']==str(n) and t['upper_e65']==r['upper_e65']
        assert int(new[n]['upper_e65'])<int(t['upper_e65'])
        assert t['v1_witness_sha256']==r['sha256']==sha((base/f'witness/d{n}.json').read_bytes())
        key=visit(k)
        assert key==(t['source_sha256'] if n==72 else entries[k]['build_stamp'])
        main=(public if n==72 else here/'src')/(k+'.lean')
        assert t['source_sha256']==sha(main.read_bytes())
        code=main.read_text('utf8')
        output=archive['Sharp72_output']if n==72 else entries[k]['compiler_output']
        assert t['output_sha256']==sha(output.encode())
        assert f'SpherePackingConstant {n} <' in code
        assert f'(A : Set (Space {n})) (radius : ℝ) (hr : 0 < radius)' in code
        assert '∀ x ∈ A, ∀ y ∈ A, x ≠ y → 2*radius ≤ dist x y' in code
        assert code.count("(("+r["upper_e65"]+" : ℝ)/10^65)")==2
        assert 'limsup (fun L : ℝ =>' in code
        for prefix in ['density','packing']:
            th=f'Shells.Example{n}.{prefix}_{n}_exact'
            assert t[prefix+'_theorem']==th
            assert f"'{th}' depends on axioms: [propext, Classical.choice, Quot.sound]" in output
        print('PASS v1.0.0 only',n,t['upper_e65'])
    assert set(checked)==set(entries)
    print('PASS',len(targets),'prior endpoints;',len(checked),'additional source records. No stronger endpoint inferred.')
if __name__=='__main__':verify()
