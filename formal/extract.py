"""Extract exactly the original a18 objective, independently of the new kernel."""

from pathlib import Path
import sys, json, hashlib, math, csv
from fractions import Fraction as Q

here = Path(__file__).resolve().parent
kit = here.parent
path = kit / "price/d72.json"
blob = path.read_bytes()
assert (
    hashlib.sha1(b"blob " + str(len(blob)).encode() + b"\0" + blob).hexdigest()
    == "5e0eb69843dd738acd9d03e89b919673dd7bf67b"
)
old = json.loads(blob)
assert old["dimension"] == 72
weights = [Q(t) for t in old["laguerre"]]
c = Q(old["C"])
scale = Q(old["s0"])
den = math.lcm(c.denominator, *(v.denominator for v in weights))
z = [int(v * den) for v in weights]
assert all(Q(x, den) == q for x, q in zip(z, weights, strict=True))
charge = int(c * den)
assert Q(charge, den) == c
z = [sum(z[::2]), sum(z[1::2])]
p = sum(z) + charge
q = sum(z[::2]) - sum(z[1::2])
assert p > 0 and q > 0
price = Q(p, q) * (scale / 8) ** 36 / math.factorial(36)
L = (price * 10**65) // 1
top = Q(58174635446087063849282367285061303, 10**45)
drop = ((1 - top / price) * 10**14) // 1
with (kit / "bounds.csv").open() as fp:
    row = next(r for r in csv.DictReader(fp) if r["n"] == "72")
    assert L == int(row["public_lower_e65"]) and drop == int(row["reduction_pct_floor_e12"])
body = f"""import ToFaces72
/-! Integer inputs for the historical comparison in dimension 72.
The even and odd coefficient sums and the charge all have the same positive
denominator {den}. It cancels from the quotient. -/
namespace Shells.Example72.Reference
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 9000
set_option maxHeartbeats 5000000

def inputs72 : List ℤ := [
{",\n".join("  " + str(v) for v in z)}]

def alternate : List ℤ → ℤ
  | [] => 0
  | x::xs => x - alternate xs

def numerator := inputs72.sum + {charge}
def denominator := alternate inputs72

def a18 : ℝ :=
  (numerator:ℝ) / denominator *
    (({scale.numerator}:ℝ) / (8*{scale.denominator}))^36 / Nat.factorial 36

theorem total : numerator = {p} := by decide +kernel
theorem alternating : denominator = {q} := by decide +kernel
theorem fact : Nat.factorial 36 = {math.factorial(36)} := by decide +kernel

theorem bracket :
    ({L}:ℝ) / 10^65 < a18 ∧
    a18 < ({L + 1}:ℝ) / 10^65 := by
  norm_num [a18,total,alternating,fact]

theorem reduction :
    ((58174635446087063849282367285061303 : ℝ) / 10^45) <
    (1 - ({drop}:ℝ)/10^14) * a18 := by
  norm_num [a18,total,alternating,fact]

end
end Shells.Example72.Reference
#print axioms Shells.Example72.Reference.reduction
#print axioms Shells.Example72.Reference.bracket
"""
out = here / "Reference72.lean"
if "--write" in sys.argv:
    out.write_text(body, encoding="utf8", newline="\n")
assert out.read_text(encoding="utf8") == body
print(len(z), L, drop)
