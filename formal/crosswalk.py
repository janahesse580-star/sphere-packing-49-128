"""Match the published and proposed scalar inputs and the dimension-72 kernel to the Lean files."""

from pathlib import Path
from fractions import Fraction as F
import sys, json, math, csv, re, subprocess, hashlib

if not __debug__:
    raise RuntimeError("assertions required")
here = Path(__file__).resolve().parent
root = here.parent
sys.path.insert(0, str(root))
import verify as v


def read(name):
    return (here / (name + ".lean")).read_text("utf8")


def numbers(text):
    return list(map(int, re.findall(r"-?\d+", text)))


def nat(name, src):
    return int(re.search(r"^def " + name + r" : ℕ := (\d+)$", src, re.M)[1])


def vals(name, src):
    return numbers(re.search(r"^def " + name + r" : List ℤ := \[([^]]+)\]$", src, re.M)[1])


def normalization():
    row = [1]
    for j in range(29):
        z = sum(c * v.X ** (j - 2 * k) for k, c in enumerate(row) if 2 * k <= j)
        assert z(1) > 0 and z / z(1) == v.angular_poly(72, [0] * j + [1, 0])
        yield int(z(1))
        coeff = 70 + 2 * j
        tail = [0] * (j + 2)
        for k, c in enumerate(row):
            m = max(0, j - 2 * k)
            if 2 * k <= j:
                tail[k] += c * (coeff - 2 * k) ** 2
            tail[k + 1] += c * m * (4 * k + m - 1 + 72 - 2 * coeff)
        row = tail


def match():
    w = v.load(root / "witness" / "d72.json")
    assert w["dimension"] == 72
    mat = read("MatrixData")
    assert F(nat("coefANum", mat), nat("coefADen", mat)) == F(w["linear"])
    assert F(nat("coefDNum", mat), nat("coefDDen", mat)) == F(w["diagonal"])
    den = nat("matrixDen", mat)
    m = re.search(r"def table : List \(Six ℤ\) := \[(.*?)\]\s*def block", mat, re.S)[1]
    blocks = [numbers(t) for t in re.findall("⟨([^⟩]+)⟩", m)]
    assert len(blocks) == 29 and all(len(b) == 6 for b in blocks)
    assert len(w["data"]) == 6 and all(len(t) == 29 for t in w["data"])
    for j, z in enumerate(normalization()):
        assert all(F(a * z, den) == F(t[j]) for a, t in zip(blocks[j], w["data"], strict=True))
    src = read("AngleData")
    d = nat("angularDen", src)
    for name, t in zip(["aa", "ab", "bb", "ac", "bc", "cc"], w["data"], strict=True):
        a = numbers(re.search(r"^  " + name + r" := \[([^]]*)\]", src, re.M)[1])
        assert v.P(a) / d == v.angular_poly(72, list(map(v.Q, t)))
    g = v.angular(72, list(map(v.Q, w["profile"])))[0]
    _, n, d = v.formula(g)
    pair = read("PairData")
    assert vals("Nvals", pair) == list(n.coeffs())
    assert vals("Dvals", pair) == list(d.coeffs())
    cuts = read("Pair72")
    bound = read("Rays")
    stop = F(nat("radiusNum", bound), nat("radiusDen", bound))
    values = [
        F(re.search(r"^def " + name + r" : ℝ := (\d+/\d+)$", cuts, re.M)[1])
        for name in ["firstCut", "secondCut"]
    ]
    assert list(map(F, w["edges"])) == [1, *values, stop]
    row = next(
        s
        for s in csv.DictReader((root / "bounds.csv").read_text("utf8").splitlines())
        if s["n"] == "72"
    )
    assert "entry.raw = " + row["upper_e65"] + " := by" in read("Sharp72")
    print(
        "PASS 72 shell edges, charges, two profile polynomials, six angular polynomials, 29 Gram blocks and final endpoint"
    )


def main():
    for m in ["project", "convert", "generate", "precision", "make_table", "extract"]:
        subprocess.run([sys.executable, "-B", "-X", "utf8", str(here / (m + ".py"))], check=True)
    match()
    manifest = json.loads((here / "sources.json").read_bytes())
    assert len(manifest) == 166
    for n, row in manifest.items():
        assert row["file"] == n.replace(".", "/") + ".lean"
        assert hashlib.sha256((here / row["file"]).read_bytes()).hexdigest() == row["sha256"]
    print("PASS all source hashes")


if __name__ == "__main__":
    main()
