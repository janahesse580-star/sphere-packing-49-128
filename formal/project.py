"""Extract the exact scalars used by the conditional Lean transfer theorem."""

from fractions import Fraction as Q
from pathlib import Path
import json, csv, hashlib, sys, math

if not __debug__:
    raise RuntimeError()
here = Path(__file__).resolve().parent
root = here.parent
PI = 314159265358979323846264338327950288419716939937510582


def row(n, line):
    raw = (root / line["path"]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == line["sha256"]
    w = json.loads(raw)
    assert int(line["n"]) == n == w["dimension"]
    v = list(map(Q, w["laguerre"]))
    charges = sum(Q(t["linear"]) ** 2 / Q(t["diagonal"]) for t in w.get("parts", [w]))
    c = Q(w["s0"]) / 2
    z = (sum(v) + charges) / (sum(v[::2]) - sum(v[1::2]))
    E = int(line["upper_e65"])
    U = (E + 10**20 - 1) // 10**20
    A = int(line["midpoint_e65"])
    L = int(line["public_lower_e65"])
    assert A == (L + E) // 2
    assert 0 < E <= U * 10**20 < A < L and z > 0 and c > 0
    k = n // 2
    if n % 2:
        assert (
            z * z * c**n * 10**90 * 10**53 < U * U * 4**k * math.prod(range(1, n + 1, 2)) ** 2 * PI
        )
    else:
        assert z * c**k * 10**45 < U * 4**k * math.factorial(k)
    return [n, k, z.numerator, z.denominator, c.numerator, c.denominator, U, E, A, L]


def extract():
    with (root / "proof/scalars.csv").open(encoding="ascii") as f:
        items = list(csv.DictReader(f))
    assert len(items) == 80
    return [row(n, r) for n, r in enumerate(items, 49)]


def text(rows):
    out = [
        "import Bridge",
        "",
        "namespace Shells",
        "set_option autoImplicit false",
        "set_option maxHeartbeats 5000000",
        "set_option maxRecDepth 100000",
        "",
        "/-- Generated from the fixed rational inputs by project.py. -/",
        "def inputs : List Row := [",
    ]
    out += [
        "  ⟨" + ", ".join(map(str, v)) + "⟩" + ("," if j < 79 else "]") for j, v in enumerate(rows)
    ]
    out += [
        "",
        "theorem dimensions : inputs.map Row.n = List.range' 49 80 := by decide +kernel",
        "theorem endpoints : inputs.all (fun r => decide r.valid) = true := by decide +kernel",
        "theorem validated (r : Row) (hr : r ∈ inputs) : r.valid := by",
        "  exact of_decide_eq_true (List.all_eq_true.mp endpoints r hr)",
        "",
        "theorem every_dimension (r : Row) (hr : r ∈ inputs) (S : PackingM.Certificate r.n)",
        "    (ratio : S.ratio = (r.p:ℝ)/r.q) (scale : S.a = (r.c:ℝ)/r.den) :",
        "    SpherePackingConstant r.n < ENNReal.ofReal r.limit :=",
        "  r.transfer (validated r hr) S ratio scale",
        "end Shells",
        "#print axioms Shells.dimensions",
        "#print axioms Shells.endpoints",
        "#print axioms Shells.every_dimension",
        "",
    ]
    return "\n".join(out)


if __name__ == "__main__":
    rows = extract()
    print("rows", len(rows), "max ratio digits", max(len(str(w[2])) for w in rows))
    f = here / "Entries.lean"
    if "--emit" in sys.argv:
        f.write_text(text(rows), encoding="utf8", newline="\n")
    assert text(rows) == f.read_text(encoding="utf8")
    print("PASS regenerated scalar table")
