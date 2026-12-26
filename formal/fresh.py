"""Optional Lean kernel replay of Sharp72 and imports after formal/rebuild.py."""

import argparse
import subprocess
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("enable assertions")
here = Path(__file__).resolve().parent
sys.path.insert(0, str(here))
import rebuild


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--deps", type=Path, required=True)
    cli.add_argument("--out", type=Path, required=True, help="existing output of rebuild.py")
    cli.add_argument("--lean", type=Path, required=True, help="actual toolchain binary")
    cli.add_argument("--paths-only", action="store_true")
    args = cli.parse_args()
    lean = args.lean.resolve()
    checker = lean.with_name("leanchecker" + lean.suffix)
    assert lean.is_file() and checker.is_file()
    target = args.out.resolve()
    graph, manifest = rebuild.scan(False)
    for m in graph:
        assert (target / Path(manifest[m]["file"]).with_suffix(".olean")).is_file(), m
    env = rebuild.environment(args.deps.resolve(), str(lean), target)
    env["LEAN_NUM_THREADS"] = "1"
    if args.paths_only:
        print("Paths ready. Kernel replay skipped by request.")
        return
    print("Running leanchecker --fresh -v Sharp72", flush=True)
    subprocess.run([str(checker), "--fresh", "-v", "Sharp72"], cwd=here, env=env, check=True)
    print("PASS fresh kernel replay of Sharp72")


if __name__ == "__main__":
    main()
