"""Reconstruct exactly the integer Euler weights used by PackingM.Chain."""

from pathlib import Path
import json, sys, hashlib, csv, math
from fractions import Fraction as F
from flint import fmpq as Q, fmpq_poly as P, fmpz as Z, fmpz_poly as T

if not __debug__:
    raise RuntimeError("assertions required")
here = Path(__file__).resolve().parent
kit = here.parent


def reconstruct(n, w):
    # Use v=s/2 here. A_j(v) is normalized at zero with parameter n/2-1.
    x = P([0, 1])
    z = list(map(Q, w["laguerre"]))
    u, v = P([1]), P([1, Q(-4, n)])
    p = z[0] * u + z[1] * v
    f = z[0] * u - z[1] * v
    for j in range(2, len(z)):
        u, v = v, ((4 * j + n - 4 - 4 * x) * v - 2 * (j - 1) * u) / (2 * j + n - 2)
        p += z[j] * v
        f += ((-1) ** j * z[j]) * v
    assert p[0] == sum(z) > 0 and f[0] == sum(z[::2]) - sum(z[1::2]) > 0
    return p, f


def advance(b, sgn, c, h):
    x = T([0, 1])
    return (b + sgn * x) * h - sgn * x * h.derivative() + c


def weights(p):
    # Unwind p = w_0 + 2*x*(q - q'). Solve for q downwards.
    n = p.degree()
    work = p.coeffs()
    ans = []
    for m in range(n, 0, -1):
        ans.append(work[0])
        nxt = [Q(0)] * (m + 1)
        for j in range(m, 0, -1):
            nxt[j - 1] = work[j] / 2 + j * nxt[j]
        work = nxt[:-1]
    ans.append(work[0])
    u = P(ans)
    return list(u.numer().coeffs()), u.denom()


def make(t):
    n = int(t["n"])
    raw = (kit / f"witness/d{n}.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest() == t["sha256"]
    w = json.loads(raw)
    assert n == w["dimension"]
    p, f = reconstruct(n, w)
    W, D = weights(p)
    X, Y = T([]), T([])
    for c in reversed(W):
        X = advance(0, 2, c, X)
        Y = advance(n, -2, c, Y)
    assert P(X) / D == p and P(Y) / D == f
    charge = sum(Q(a["linear"]) ** 2 / Q(a["diagonal"]) for a in w.get("parts", [w]))
    ratio = (p[0] + charge) / f[0]
    scale = Q(w["s0"]) / 2
    assert scale >= 1 and charge > 0 and ratio > 0

    def frac(v):
        return [int(v.numerator), int(v.denominator)]

    return dict(
        n=n,
        den=int(D),
        weights=list(map(int, W)),
        x0=int(X[0]),
        y0=int(Y[0]),
        scale=frac(scale),
        charge=frac(charge),
        ratio=frac(ratio),
        sha256=t["sha256"],
    )


def lean72(v):
    n = v["n"]
    assert n == 72
    a, b = v["charge"]
    c, d = v["ratio"]
    i, j = v["scale"]
    out = [
        "import Assembly",
        "",
        "namespace Shells.Example72",
        "open PackingM",
        "open scoped ENNReal",
        "set_option autoImplicit false",
        "set_option maxHeartbeats 16000000",
        "set_option maxRecDepth 60000",
        "def entry : Row := inputs[23]’(by decide +kernel)".replace("’", chr(39)),
        "theorem member : entry ∈ inputs := List.getElem_mem _",
        "theorem dimension : entry.n = 72 := by decide +kernel",
        "def data : Expansion where",
        f"  den := {v['den']}",
        "  den_pos := by decide +kernel",
        "  weights := [",
    ]
    out += [
        "    " + str(z) + ("," if k + 1 < len(v["weights"]) else "]")
        for k, z in enumerate(v["weights"])
    ]
    out += [
        f"def chargeNumer : ℕ := {a}",
        f"def chargeDen : ℕ := {b}",
        f"def spatial0 : ℤ := {v['x0']}",
        f"def spectral0 : ℤ := {v['y0']}",
        "theorem checked :",
        "    (chain 0 2 data.weights).headD 0 = spatial0 ∧",
        "    (chain 72 (-2) data.weights).headD 0 = spectral0 ∧",
        "    0 < spatial0 ∧ 0 < spectral0 ∧ 0 < chargeDen ∧ 0 < entry.q ∧",
        "    0 < entry.den ∧ entry.den ≤ entry.c ∧",
        "    (spatial0 * chargeDen + chargeNumer * data.den) * entry.q =",
        "      (entry.p:ℤ) * spectral0 * chargeDen := by decide +kernel",
        f"theorem expected : entry.p = {c} ∧ entry.q = {d} ∧",
        f"    entry.c = {i} ∧ entry.den = {j} := by decide +kernel",
        "end Shells.Example72",
        "#print axioms Shells.Example72.checked",
        "",
    ]
    return "\n".join(out)


def output(f, s):
    if "--write" in sys.argv:
        f.write_text(s, encoding="utf8", newline="\n")
    assert s == f.read_text("utf8")


if __name__ == "__main__":
    with (kit / "bounds.csv").open(encoding="ascii") as f:
        rows = list(csv.DictReader(f))
    assert [int(r["n"]) for r in rows] == list(range(49, 129))
    out = [make(t) for t in rows]
    entry = out[23]
    output(here / "Inputs72.lean", lean72(entry))
    output(here / "euler.json", json.dumps(out, indent=1) + "\n")
    print("PASS", len(out), "exact Euler Fourier pairs")
    print(
        "n=72", len(entry["weights"]), "den digits", len(str(entry["den"])), "ratio", entry["ratio"]
    )
