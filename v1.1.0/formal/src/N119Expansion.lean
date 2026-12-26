import N119Combine
namespace Shells.Example119
noncomputable section
open PackingBase PackingBase.Harmonic PackingM Form Set
set_option autoImplicit false
set_option maxHeartbeats 60000000
set_option maxRecDepth 30000

theorem fits00 : same 0 0 = true := by decide +kernel
theorem fits01 : same 0 1 = true := by decide +kernel
theorem fits02 : same 0 2 = true := by decide +kernel
theorem fits10 : same 1 0 = true := by decide +kernel
theorem fits11 : same 1 1 = true := by decide +kernel
theorem fits12 : same 1 2 = true := by decide +kernel
theorem fits20 : same 2 0 = true := by decide +kernel
theorem fits21 : same 2 1 = true := by decide +kernel
theorem fits22 : same 2 2 = true := by decide +kernel

theorem all_fit (i j : ℕ) : same i j = true := by
  rcases i with _|(_|i) <;> rcases j with _|(_|j)
  · exact fits00
  · exact fits01
  · exact fits02
  · exact fits10
  · exact fits11
  · exact fits12
  · exact fits20
  · exact fits21
  · exact fits22

theorem expanded (i j : ℕ) (t : ℝ) :
    angle i j t = scalarBlock 0 i j +
      ∑ q ∈ Finset.range 37, scalarBlock (q+1) i j * zonalFun q t :=
  block_synthesis i j (all_fit i j) t
end
end Shells.Example119

#print axioms Shells.Example119.expanded
