"""The alternative verifier. This also reproves the historic 51D angular component."""

import csv, sys, argparse, json, time, hashlib
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from bins import check
import tight

if not __debug__:
    raise RuntimeError("enable assertions")
base = Path(__file__).resolve().parent.parent


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def process(record):
    n = int(record["n"])
    path = base / "witness" / f"d{n}.json"
    assert sha(path) == record["sha256"]
    raw = json.loads(path.read_bytes())
    assert raw["dimension"] == n
    t = time.monotonic()
    r = check(raw)
    assert r["upper_e65"] == int(record["upper_e65"]) and r["matrix51"] == (n == 51)
    assert len(r["geometry"]) == 1 + int(n == 51)
    assert all(len(c["boxes"]) == 19 for c in r["geometry"])
    r["sha256"] = sha(path)
    print("CHECK", n, r["upper_e65"], "seconds", round(time.monotonic() - t, 2), flush=True)
    return r


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("dimensions", nargs="*", type=int)
    p.add_argument("--report", type=Path)
    p.add_argument("-j", type=int, default=4)
    o = p.parse_args()
    with (base / "bounds.csv").open(encoding="ascii") as f:
        rows = list(csv.DictReader(f))
    assert [int(r["n"]) for r in rows] == list(range(49, 129))
    if o.dimensions:
        assert set(o.dimensions) <= set(range(49, 129))
        rows = [r for r in rows if int(r["n"]) in o.dimensions]
    assert rows
    report = {}
    with ProcessPoolExecutor(o.j) as workers:
        angular = workers.submit(tight.review) if any(r["n"] == "51" for r in rows) else None
        report["rows"] = list(workers.map(process, reversed(rows)))[::-1]
        if angular is not None:
            report["matrix"] = angular.result()
    if o.report:
        with o.report.open("x", encoding="ascii") as f:
            json.dump(report, f, indent=1)
            f.write("\n")
    print("PASS", len(rows), "alternative proofs")


if __name__ == "__main__":
    main()
