import N119Charges

/-! All non-rectangular obligations are discharged, including the full scalar profile,
the six angular polynomials and the displacement-space Gram representation. -/
namespace Shells.Example119
noncomputable section
open PackingBase PackingBase.Harmonic PackingM Form Set
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 30000

open MeasureTheory Metric Filter
open scoped ENNReal

def blocks119 : Blocks bands (Space 119) where
  n := 37
  a := coefA
  d := coefD
  B := angle 0 0 1
  a_pos := positiveA
  d_pos := positiveDg
  B_pos := value_pos
  normalization := rfl
  m := scalarBlock 0
  m00 := normalized
  mGram := scalar_gram (by decide)
  M := fun q => scalarBlock (q+1)
  MG := fun q h => scalar_gram (Nat.succ_lt_succ h)
  z := zonalKernel
  zG := fun q _ => zonal_gram q
  g := zonalFun
  angular := fun q _ => zonal_eval q
  synthesis := expanded

theorem gain_eq (r : ℝ) : blocks119.gain r = received r := by
  unfold Blocks.gain received
  simp only [blocks119,bands,Blocks.factor]
  by_cases h : r < edge
  · simp only [h,ite_true]
    exact coefficients (tag r) r
  · simp only [h,ite_false]

end
end Shells.Example119
#print axioms Shells.Example119.gain_eq
