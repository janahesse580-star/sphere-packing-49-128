"""Extract all a18 inputs. The common denominator cancels in each value quotient."""

from precision import here, store
from fractions import Fraction as F
import csv, math, json, hashlib, sys


def generate():
    src = here.parent
    rows = list(csv.DictReader((src / "bounds.csv").read_text(encoding="utf8").splitlines()))
    pins = json.loads((src / "price/pin.json").read_bytes())
    assert pins["head"][0] == "fcd7f658e7b1b15bf1811608e59fe8775300dc1a"
    out = [
        "import ComparisonRule",
        "namespace Shells.Values",
        "set_option autoImplicit false",
        "set_option maxRecDepth 60000",
        "set_option maxHeartbeats 90000000",
    ]
    for n, row, pin in zip(range(49, 129), rows, pins["rows"], strict=True):
        path = src / "price" / f"d{n}.json"
        data = path.read_bytes()
        blob = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
        assert blob == pin["sha"] == row["public_blob"]
        old = json.loads(data)
        assert old["dimension"] == pin["n"] == int(row["n"]) == n
        s = F(old["s0"]) / 2
        z = [F(k) for k in old["laguerre"]]
        c = F(old["C"])
        den = math.lcm(c.denominator, *(q.denominator for q in z))
        assert den > 0 and s > 0 and c > 0
        zs = [int(q * den) for q in z]
        charge = int(c * den)
        assert all(F(v, den) == q for v, q in zip(zs, z, strict=True))
        assert F(charge, den) == c
        zs = [sum(zs[::2]), sum(zs[1::2])]
        rate = int(row["reduction_pct_floor_e12"])
        out += [
            "",
            f"-- Common denominator {den}",
            f"def previous{n} : Published where",
            f"  n := {n}",
            f"  c := {s.numerator}",
            f"  den := {s.denominator}",
            "  z := [",
            "    " + ",\n    ".join(map(str, zs)) + "]",
            f"  charge := {charge}",
            f"  drop := {rate}",
        ]
    out += [
        "",
        "def published : List Published := [",
        "  " + ",\n  ".join(f"previous{n}" for n in range(49, 129)) + "]",
        "",
        "def comparisons := inputs.zip published",
        "theorem indices : comparisons.map (fun e => e.1.n) = List.range\\x27 49 80 := by decide +kernel".replace(
            "\\x27", chr(39)
        ),
        "theorem complete : comparisons.map Prod.fst = inputs := by",
        "  apply List.map_fst_zip",
        "  decide +kernel",
        "theorem validated_pairs : comparisons.all (fun e => decide (aligned e.1 e.2)) = true := by",
        "  decide +kernel",
        "theorem valid_pair (r : Row) (b : Published) (h : (r,b) ∈ comparisons) : aligned r b :=",
        "  of_decide_eq_true (List.all_eq_true.mp validated_pairs (r,b) h)",
        "end Shells.Values",
        "#print axioms Shells.Values.validated_pairs",
        "#print axioms Shells.Values.indices",
        "",
    ]
    store("Values80.lean", "\n".join(out))


if __name__ == "__main__":
    generate()
