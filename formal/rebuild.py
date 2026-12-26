"""Build the proof in an empty output directory with only local pinned dependencies."""

import argparse, json, hashlib, re, subprocess, os, time, shutil
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED

root = Path(__file__).resolve().parent
if not __debug__:
    raise RuntimeError("Run without -O")

disallowed = re.compile(
    r"\b(sorryAx|sorry|admit|axiom|native_decide|ofReduceNat|ofReduceBool|unsafe|implemented_by|trustCompiler)\b"
)
dep_re = re.compile(r"^(?:public |meta |private )*import\s+([\w.]+)", re.M)
allowed = {"propext", "Classical.choice", "Quot.sound"}


def scan(all_dims):
    manifest = json.loads((root / "sources.json").read_bytes())
    assert len(manifest) == 166
    edges = {}
    for k, v in manifest.items():
        assert v["file"] == k.replace(".", "/") + ".lean"
        raw = (root / v["file"]).read_bytes()
        assert hashlib.sha256(raw).hexdigest() == v["sha256"], k
        body = raw.decode("utf8")
        assert not disallowed.search(body), k
        edges[k] = set()
        for m in dep_re.findall(body):
            if m in manifest:
                edges[k].add(m)
            else:
                assert m.startswith(("Mathlib.", "Lean.", "Std.", "Batteries.")), m

    def reach(name, s):
        if name not in s:
            s.add(name)
            for child in edges[name]:
                reach(child, s)

    core = set()
    reach("Sharp72", core)
    full = core.copy()
    reach("AllRays", full)
    reach("GridTests", full)
    assert set(manifest) == full, set(manifest) - full
    print("declared", len(full), "72-dimensional dependency closure", len(core), flush=True)
    return {m: edges[m] for m in (full if all_dims else core)}, manifest


def environment(deps, lean, dst):
    env = dict(os.environ, LEAN_NUM_THREADS="2")
    pins = json.loads((root / "lake-manifest.json").read_bytes())["packages"]
    libdirs = [str(dst)]
    for spec in pins:
        pkg = deps / spec["name"]
        assert (
            subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=pkg).decode().strip()
            == spec["rev"]
        )
        assert not subprocess.check_output(
            ["git", "status", "--porcelain", "--untracked-files=no"], cwd=pkg
        ), pkg
        lib = pkg / ".lake/build/lib/lean"
        if lib.is_dir():
            libdirs.append(str(lib))
    env["LEAN_PATH"] = os.pathsep.join(libdirs)
    version = subprocess.check_output([lean, "--version"], cwd=root, env=env).decode().strip()
    print(version, flush=True)
    assert "4.37.0" in version and "8ace68f13a4e75a6379035dc8cb6366221ca8c1d" in version
    print(len(pins), "locked package commits; tracked files clean", flush=True)
    return env


def run():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--deps", type=Path, default=root / ".lake/packages")
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--lean", default=shutil.which("lean"))
    p.add_argument(
        "--all",
        action="store_true",
        help="also check Euler and ray certificates for all 80 dimensions",
    )
    p.add_argument("-j", type=int, choices=[1, 2, 3, 4], default=1)
    p.add_argument("--scan", action="store_true")
    o = p.parse_args()
    graph, man = scan(o.all)
    if o.scan:
        return
    dst = o.out.resolve()
    dst.mkdir(exist_ok=True, parents=True)
    assert not list(dst.iterdir()), "use a fresh output directory"
    lean = o.lean
    if lean and Path(lean).is_file():
        lean = str(Path(lean).resolve())
    assert lean, "supply --lean or put lean on PATH"
    env = environment(o.deps.resolve(), lean, dst)
    started = time.monotonic()

    def one(name):
        src = Path(man[name]["file"])
        assert hashlib.sha256((root / src).read_bytes()).hexdigest() == man[name]["sha256"]
        obj = dst / src.with_suffix(".olean")
        obj.parent.mkdir(parents=True, exist_ok=True)
        t0 = time.monotonic()
        r = subprocess.run(
            [lean, "-j", "2", "-R", ".", str(src), "-o", str(obj)],
            cwd=root,
            env=env,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
        )
        z = r.stdout.decode("utf8", errors="replace")
        (dst / (name + ".log")).write_text(z, encoding="utf8")
        if r.returncode or re.search(r"error:|warning:|sorryAx", z):
            print(name, z[-1800:], flush=True)
            raise RuntimeError(name)
        assert obj.is_file()
        for values in re.findall(r"depends on axioms: \[([^]]*)\]", z):
            assert set(values.split(", ")) <= allowed, name
        if name == "Sharp72":
            for t in ["density_72_exact", "packing_72_exact"]:
                assert (
                    f"'Shells.Example72.{t}' depends on axioms: [propext, Classical.choice, Quot.sound]"
                    in z
                )
        if name == "Comparison72":
            for t in [
                "density_72",
                "packing_72",
                "density_below_reference",
                "packing_below_reference",
            ]:
                assert (
                    f"'Shells.Example72.{t}' depends on axioms: [propext, Classical.choice, Quot.sound]"
                    in z
                )
        return name, round(time.monotonic() - t0, 1)

    todo = set(graph)
    done = set()
    pending = set()

    def priority(m):
        return (-((root / man[m]["file"]).stat().st_size), m)

    with ThreadPoolExecutor(o.j) as pool:
        while todo or pending:
            ready = sorted((m for m in todo if graph[m] <= done), key=priority)
            for m in ready[: o.j - len(pending)]:
                pending.add(pool.submit(one, m))
                todo.remove(m)
            assert pending, "dependency cycle"
            fin, pending = wait(pending, return_when=FIRST_COMPLETED)
            for f in fin:
                m, d = f.result()
                done.add(m)
                print("PASS", len(done), m, d, flush=True)
    assert done == set(graph)
    for name in ["AllRays", "Density72", "Reference72", "Comparison72", "PriceTheorem", "Sharp72"]:
        if name in done:
            print((dst / (name + ".log")).read_text(encoding="utf8"))
    print("PASS", len(done), "modules in", round(time.monotonic() - started, 1), "seconds")


if __name__ == "__main__":
    run()
