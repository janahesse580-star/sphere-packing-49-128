import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Reduction to boundary faces for cyclic inequalities with a shared radial profile.
The three inputs to `propagate` are angular values, in order of decreasing opposite side.
No assumption is made that all of them are evaluations of the same polynomial. -/
set_option autoImplicit false
set_option maxHeartbeats 1200000
namespace Shells
open Set

/-- The logarithmic derivative is increasing as a function of log length. -/
structure Profile (R R' : ℝ → ℝ) (L : ℝ) : Prop where
  pos : ∀ x ∈ Icc 1 L, 0 < R x
  diff : ∀ x ∈ Icc 1 L, HasDerivAt R (R' x) x
  mono : MonotoneOn (fun x => x * R' x / R x) (Icc 1 L)

variable {R R' : ℝ → ℝ} {L : ℝ}

theorem Profile.ratio (h : Profile R R' L) {s r q : ℝ}
    (hs : 0 < s) (hsr : s ≤ r) (hr : r ≤ L)
    (hq : 0 < q) (hq1 : q ≤ 1) (hbase : 1 ≤ q*s) :
    R s / R r ≤ R (q*s) / R (q*r) := by
  have hr0 : 0 < r := hs.trans_le hsr
  have hsI (t : ℝ) (ht : t ∈ Icc q 1) : t*s ∈ Icc 1 L := by
    exact ⟨hbase.trans (mul_le_mul_of_nonneg_right ht.1 hs.le),
      (mul_le_of_le_one_left hs.le ht.2).trans (hsr.trans hr)⟩
  have hrI (t : ℝ) (ht : t ∈ Icc q 1) : t*r ∈ Icc 1 L := by
    exact ⟨(hsI t ht).1.trans (mul_le_mul_of_nonneg_left hsr (hq.le.trans ht.1)),
      (mul_le_of_le_one_left hr0.le ht.2).trans hr⟩
  let f := fun t => R (t*s) / R (t*r)
  let g := fun t => (R' (t*s) * s * R (t*r) - R (t*s) * (R' (t*r) * r)) / (R (t*r))^2
  have hd (t : ℝ) (ht : t ∈ Icc q 1) : HasDerivAt f (g t) t := by
    have ds : HasDerivAt (fun z => R (z*s)) (R' (t*s) * s) t := by
      simpa only [Function.comp_def, one_mul] using
        (h.diff _ (hsI t ht)).comp t ((hasDerivAt_id' t).mul_const s)
    have dr : HasDerivAt (fun z => R (z*r)) (R' (t*r) * r) t := by
      simpa only [Function.comp_def, one_mul] using
        (h.diff _ (hrI t ht)).comp t ((hasDerivAt_id' t).mul_const r)
    exact ds.div dr (h.pos _ (hrI t ht)).ne'
  have ha : AntitoneOn f (Icc q 1) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
    · exact fun t ht => (hd t ht).continuousAt.continuousWithinAt
    · exact fun t ht => (hd t (interior_subset ht)).differentiableAt.differentiableWithinAt
    · intro t hti
      have ht := interior_subset hti
      rw [(hd t ht).deriv]
      have tp : 0 < t := hq.trans_le ht.1
      have e := h.mono (hsI t ht) (hrI t ht) (mul_le_mul_of_nonneg_left hsr tp.le)
      have u := (div_le_div_iff₀ (h.pos _ (hsI t ht)) (h.pos _ (hrI t ht))).mp e
      apply div_nonpos_of_nonpos_of_nonneg _ (sq_nonneg _)
      apply sub_nonpos.mpr
      apply le_of_mul_le_mul_left _ tp
      linarith only [u]
  simpa [f] using ha (left_mem_Icc.mpr hq1) (right_mem_Icc.mpr hq1) hq1

/-- At a fixed shape, the first term cannot increase through zero after dilation. -/
theorem propagate {a b c p P q Q : ℝ}
    (ha : a ≤ 0) (hc : 0 ≤ c)
    (hp : 0 ≤ p) (hpP : p ≤ P) (hqQ : q ≤ Q)
    (hface : a + (b+c*Q)*P ≤ 0) :
    a + (b+c*q)*p ≤ 0 := by
  rcases le_total (b+c*q) 0 with hneg|hpos
  · exact add_nonpos ha (mul_nonpos_of_nonpos_of_nonneg hneg hp)
  · have h := le_trans (mul_le_mul_of_nonneg_left hpP hpos)
        (mul_le_mul_of_nonneg_right (add_le_add (le_refl b)
          (mul_le_mul_of_nonneg_left hqQ hc)) (hp.trans hpP))
    exact le_trans (add_le_add (le_refl a) h) hface

theorem normalize {a b c p r v : ℝ} (hr : 0 < r) (hv : 0 < v) :
    a*v+b*r+c*p ≤ 0 ↔ a+(b+c*(p/r))*(r/v) ≤ 0 := by
  have e : (a+(b+c*(p/r))*(r/v))*v = a*v+b*r+c*p := by
    field_simp
    ring
  rw [← e]
  constructor
  · intro hu
    apply le_of_mul_le_mul_right _ hv
    rwa [zero_mul]
  · exact fun hu => mul_nonpos_of_nonpos_of_nonneg hu hv.le

/-- The third coefficient may be positive, negative together with the second one,
or simply dropped as an additional boundary test. -/
theorem Profile.ray (h : Profile R R' L) {s r v q a b c : ℝ}
    (hs : 1 ≤ s) (hsr : s ≤ r) (hrv : r ≤ v) (hv : v ≤ L)
    (hq : 0 < q) (hq1 : q ≤ 1) (hstart : 1 ≤ q*s)
    (ha : a ≤ 0)
    (hface : a*R (q*v) + b*R (q*r) + c*R (q*s) ≤ 0)
    (hdrop : c < 0 → b ≤ 0 ∨ a*R (q*v) + b*R (q*r) ≤ 0) :
    a*R v + b*R r + c*R s ≤ 0 := by
  have s0 : 0 < s := zero_lt_one.trans_le hs
  have r0 := s0.trans_le hsr
  have v0 := r0.trans_le hrv
  have qs := mul_le_mul_of_nonneg_left hsr hq.le
  have qr := mul_le_mul_of_nonneg_left hrv hq.le
  have qv := (mul_le_of_le_one_left v0.le hq1).trans hv
  have ps := h.pos s ⟨hs,hsr.trans (hrv.trans hv)⟩
  have pr := h.pos r ⟨hs.trans hsr,hrv.trans hv⟩
  have pv := h.pos v ⟨(hs.trans hsr).trans hrv,hv⟩
  have pr' := h.pos (q*r) ⟨hstart.trans qs,qr.trans qv⟩
  have pv' := h.pos (q*v) ⟨(hstart.trans qs).trans qr,qv⟩
  have push (z : ℝ) (hz : 0 ≤ z)
      (h0 : a*R (q*v) + b*R (q*r) + z*R (q*s) ≤ 0) :
      a*R v + b*R r + z*R s ≤ 0 := by
    exact (normalize pr pv).mpr (propagate ha hz (div_pos pr pv).le
      (h.ratio r0 hrv hv hq hq1 (hstart.trans qs))
      (h.ratio s0 hsr (hrv.trans hv) hq hq1 hstart)
      ((normalize pr' pv').mp h0))
  rcases lt_or_ge c 0 with hc|hc
  · have tail := mul_nonpos_of_nonpos_of_nonneg hc.le ps.le
    rcases hdrop hc with hb|hb
    · exact add_nonpos (add_nonpos (mul_nonpos_of_nonpos_of_nonneg ha pv.le)
        (mul_nonpos_of_nonpos_of_nonneg hb pr.le)) tail
    · have e := push 0 le_rfl (by simpa using hb)
      rw [zero_mul,add_zero] at e
      exact add_nonpos e tail
  · exact push c hc hface

end Shells
