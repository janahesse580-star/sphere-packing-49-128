"""Write small Lean modules for every exact Euler expansion."""

import json, sys
from pathlib import Path

if not __debug__:
    raise RuntimeError()
D = Path(__file__).resolve().parent
rows = json.loads((D / "euler.json").read_bytes())
assert [r["n"] for r in rows] == list(range(49, 129))
opts = [
    "set_option maxHeartbeats 24000000",
    "set_option maxRecDepth 80000",
    "set_option autoImplicit false",
    "namespace Shells",
]


def emit(name, src):
    text = "\n".join(src) + "\n"
    f = D / (name + ".lean")
    if "--write" in sys.argv:
        f.write_text(text, encoding="utf8", newline="\n")
    assert f.read_text("utf8") == text


imports = []
xs = []
for start in range(0, len(rows), 5):
    s = ["import Roster"]
    if start <= 23 < start + 5:
        s += ["import Bound72"]
    s += [""] + opts
    name = "Euler" + str(start // 5 + 1).zfill(2)
    imports.append("import " + name)
    for row in rows[start : start + 5]:
        n = row["n"]
        a, b = row["charge"]
        xs.append(f"  euler{n}")
        if n == 72:
            s += [
                "def euler72 : Receipt :=",
                "  ⟨Example72.entry,Example72.data,Example72.chargeNumer,Example72.chargeDen,",
                "   Example72.spatial0,Example72.spectral0,Example72.member,Example72.weights_ok⟩",
            ]
        else:
            s += [
                f"def euler{n} : Receipt where",
                f"  r := inputs[{n - 49}]'(by decide +kernel)",
                "  w := {",
                f"    den := {row['den']}",
                "    den_pos := by decide +kernel",
                "    weights := [",
            ]
            s += [
                "      " + str(z) + ("," if j + 1 < len(row["weights"]) else "] }")
                for j, z in enumerate(row["weights"])
            ]
            s += [
                f"  p := {a}",
                f"  q := {b}",
                f"  u := {row['x0']}",
                f"  v := {row['y0']}",
                "  member := List.getElem_mem _",
                "  exactData := by decide +kernel",
                "",
            ]
        s += [f"#print axioms euler{n}"]
    emit(name, s + ["end Shells"])
s = (
    imports
    + [""]
    + opts
    + [
        "def receipts : List Receipt := [",
        ",\n".join(xs) + "]",
        "",
        "theorem table_match : receipts.map Receipt.r = inputs := by rfl",
        "theorem dimensions_exact : (receipts.map Receipt.r).map Row.n = List.range' 49 80 := by",
        "  rw [table_match,dimensions]",
        "theorem hasReceipt (r : Row) (h : r ∈ inputs) : ∃ e ∈ receipts, e.r = r := by",
        "  rw [← table_match] at h",
        "  exact List.mem_map.mp h",
        "end Shells",
        "#print axioms Shells.table_match",
        "#print axioms Shells.dimensions_exact",
        "#print axioms Shells.hasReceipt",
        "#print axioms Shells.Receipt.bound",
        "#print axioms Shells.Example72.packing",
    ]
)
emit("AllEuler", s)
print("PASS", len(rows), "rows", len(imports), "modules")
