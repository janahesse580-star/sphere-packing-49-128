"""Rebuild the separate, hash-locked reference inputs for v1.0.0.

Usage from the project root:
    python -B scripts/fetch.py
    python -B scripts/fetch.py --check
    python -B scripts/fetch.py --only-51
    python -B scripts/fetch.py --from-dir /path/with/frozen.json/and/dNN.json
No network access in --check or --from-dir mode. No code is fetched or run.
"""
import argparse
import hashlib
import json
import math
import time
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
A18 = "fcd7f658e7b1b15bf1811608e59fe8775300dc1a"
GEO = "1b95e843f074417369fe054a00c3a4dc007db098"
PREVIOUS = "6393ed363bf425a69334448e00ba318962d6b1bb"
G_HASH = "0fd59e67c3c9b213cfdb03bfd9002063405bb0640e2b785b67217fd95eb3ae5f"
B_HASH = "7cc4d663094d2aee4eaca84704a08502f5aa751a1cca26f523672b65711c9395"
HOST = "https://raw.githubusercontent.com/"
G_PATH = "verifications/general51_jointp6_20261117/geometry/dim51/frozen.json"


def checked(b, digest, name):
    if hashlib.sha256(b).hexdigest() != digest:
        raise ValueError(f"SHA-256 mismatch for {name}")
    return b


def fetch(options, url, digest):
    basename = url.rsplit("/", 1)[1]
    if options.check:
        raise RuntimeError("fetch disabled")
    if options.from_dir:
        return checked((options.from_dir / basename).read_bytes(), digest, basename)
    for attempt in range(4):
        try:
            with urllib.request.urlopen(HOST + url, timeout=40) as r:
                return checked(r.read(4 * 1024 * 1024), digest, url)
        except OSError:
            if attempt == 3:
                raise
            time.sleep(2**attempt)


def provide(options, target, digest, producer):
    p = ROOT / target
    if p.exists() or options.check:
        return checked(p.read_bytes(), digest, target)
    b = checked(producer(), digest, target)
    with p.open("xb") as out:
        out.write(b)
    return b


def angular(options):
    if options.previous:
        return fetch(options, f"janahesse580-star/sphere-packing-51d/{PREVIOUS}/data/angular.json", B_HASH)
    g = json.loads(fetch(options, f"alexlegeartis/SpherePackings/{GEO}/{G_PATH}", G_HASH))
    if int(g["dimension"]) != 51 or len(g["B"]) != 30 or len(g["co"]) != 30:
        raise ValueError("unexpected angular input")
    blocks = []
    for U, c in zip(g["B"], g["co"], strict=True):
        z = [Fraction(U[a][b]) * Fraction(c) / Fraction(g["q"])**2
             for a in range(3) for b in range(a, 3)]
        den = math.lcm(*(t.denominator for t in z))
        blocks.append([den] + [int(t * den) for t in z])
    return (json.dumps({"blocks": blocks, "q": g["q"]}, indent=1) + "\n").encode("ascii")


def historical(options):
    pin = json.loads((ROOT / "price/pin.json").read_bytes())
    if pin["head"][0] != A18 or [r["n"] for r in pin["rows"]] != list(range(49, 129)):
        raise ValueError("wrong reference snapshot")

    def one(r):
        n = r["n"]
        name = f"d{n}.json"
        rel = f"a18/certificates/{name}"
        if r["rel"] != rel:
            raise ValueError(name)
        b = provide(options, "price/" + name, r["sha256"],
                    lambda: fetch(options, f"JUrban/sp2/{A18}/sprint/{rel}", r["sha256"]))
        blob = hashlib.sha1(("blob %d\0" % len(b)).encode("ascii") + b).hexdigest()
        if blob != r["sha"] or len(b) != r["bytes"] or json.loads(b)["dimension"] != n:
            raise ValueError(name)
        return n

    with ThreadPoolExecutor(max_workers=4) as workers:
        rows = list(workers.map(one, pin["rows"]))
    print("PASS", len(rows), "a18 comparison files (SHA-256 and Git blob IDs)")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    mode = p.add_mutually_exclusive_group()
    mode.add_argument("--from-dir", type=Path, help="flat directory of local source files")
    mode.add_argument("--check", action="store_true", help="only verify inputs already restored")
    p.add_argument("--only-51", action="store_true", help="skip the 80 historical comparison files")
    p.add_argument("--previous", action="store_true", help="use the earlier 51d archive's angular.json")
    options = p.parse_args()
    provide(options, "proof/angular.json", B_HASH, lambda: angular(options))
    print("PASS dimension 51 angular input", B_HASH)
    if not options.only_51:
        historical(options)


if __name__ == "__main__":
    main()
