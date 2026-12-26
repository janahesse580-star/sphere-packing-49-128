"""Nested radicals for two rational bounds on pi. Each inequality is proved in Lean."""

from pathlib import Path
from math import isqrt
import sys

here = Path(__file__).resolve().parent


def store(name, body):
    p = here / name
    if "--write" in sys.argv:
        p.write_text(body, encoding="utf8", newline="\n")
    assert p.read_text(encoding="utf8") == body


def main():
    num = 31415926535897932384626433832795028841971693993751058209749445923078164
    assert len(str(num)) == 71
    r = 10**175
    out = [
        "import PackingM.Pi",
        "namespace Shells.Values",
        "noncomputable section",
        "open scoped Real",
        "set_option autoImplicit false",
        "set_option maxRecDepth 16000",
        "set_option maxHeartbeats 14000000",
        f"def low : ℕ := {num}",
        f"def high : ℕ := {num + 1}",
    ]
    for mode, tag, direction in [("lower", "low", "up"), ("upper", "high", "down")]:
        t = f"({tag}:ℝ)/10^70"
        proposition = f"{t} < π" if mode == "lower" else f"π < {t}"
        out.extend(
            [
                f"theorem pi_{tag} : {proposition} := by",
                f"  unfold {tag}",
                f"  apply Real.pi_{mode}_bound_start 126",
            ]
        )
        a = 0
        for j in range(126):
            a = isqrt((2 * r + a) * r) + (1 if mode == "lower" else 0)
            out.append(
                f"  refine Real.sqrtTwoAddSeries_step_{direction} {a} {r} ?_ (by decide +kernel) (by decide +kernel) (by decide +kernel)"
            )
        out.append("  norm_num [Real.sqrtTwoAddSeries]")
        if mode == "upper":
            out.append("  norm_num")
    out.extend(
        [
            "end",
            "end Shells.Values",
            "#print axioms Shells.Values.pi_low",
            "#print axioms Shells.Values.pi_high",
            "",
        ]
    )
    store("PrecisePi.lean", "\n".join(out))


if __name__ == "__main__":
    main()
