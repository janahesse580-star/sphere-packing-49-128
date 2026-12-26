"""Regenerate the typeset table sources deterministically, or check them by default."""

from pathlib import Path
import csv, json, sys
from fractions import Fraction

if not __debug__:
    raise RuntimeError()
k = Path(__file__).resolve().parent.parent


def verify(f, data):
    f = k / "paper" / f
    if "--write" in sys.argv:
        f.write_text(data, encoding="ascii", newline="\n")
    assert f.read_text(encoding="ascii") == data


def sci(s):
    significand, e = s.split("E")
    return "$" + significand + r"\times 10^{" + str(int(e)) + "}$"


with (k / "bounds.csv").open(encoding="ascii") as inp:
    rows = list(csv.DictReader(inp))
assert [int(r["n"]) for r in rows] == list(range(49, 129))
m = [[0, 0, 0, 0] for i in range(2)]
for w in rows:
    n = int(w["n"])
    a = json.loads((k / "witness" / f"d{n}.json").read_bytes())
    c = [p for p in a.get("parts", [a]) if p["kind"] == "nested-v1"]
    t = m[int(n == 51)]
    t[0] += len(c)
    t[1] += sum(len(p["data"][0]) for p in c)
    t[2] += len(c) * 19
    t[3] += len({Fraction(b) for p in c for b in p["edges"]}) - 1 + int(n == 51)
for j, f in enumerate(["table-a.tex", "table-b.tex"]):
    data = []
    for u, r in enumerate(rows[j * 40 : (j + 1) * 40]):
        if u and u % 10 == 0:
            data.append(r"\addlinespace[3pt]")
        data.append(
            " & ".join(
                [r["n"], sci(r["public_upper"]), sci(r["display_upper"]), r["reduction_pct_floor"]]
            )
            + r" \\"
        )
    verify(f, "\n".join(data) + "\n")
counts = [sum(y) for y in zip(*m)]
assert counts == [81, 2597, 1539, 242]
data = []
for title, a in zip([r"$n\ne 51$ (79 cases)", r"$n=51$", r"\midrule All cases"], m + [counts]):
    data.append(" & ".join([title] + [f"{j:,}" for j in a]) + r" \\")
verify("counts.tex", "\n".join(data) + "\n")
print("PASS print tables and counts")

focus = []
for r in rows:
    n = int(r["n"])
    if n in (49, 51, 55, 64, 65, 71, 72, 93, 119, 128) or 97 <= n <= 103:
        part = r["reduction_pct_floor"][:8]
        assert (
            Fraction(part)
            <= Fraction(r["reduction_pct_floor"])
            < Fraction(part) + Fraction(1, 10**6)
        )
        focus.append(
            " & ".join([r["n"], sci(r["public_upper"]), sci(r["display_upper"]), part]) + r" \\"
        )
verify("focus.tex", "\n".join(focus) + "\n")
print("PASS focus rows", len(focus))
