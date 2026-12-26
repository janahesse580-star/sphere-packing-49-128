import Rounding
namespace Shells.Values
noncomputable section
open PackingM PackingM.Certificate
open scoped Real ENNReal
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 32000


def proposal (r : Row) := score r.n r.k ((r.p:ℝ)/r.q) ((r.c:ℝ)/r.den)

/-- The even and odd coefficient sums and the charge have a common
positive denominator. This denominator cancels in the quotient. -/
structure Published where
  n : ℕ
  c : ℕ
  den : ℕ
  z : List ℤ
  charge : ℕ
  drop : ℕ

def alternating : List ℤ → ℤ
  | [] => 0
  | a::z => a - alternating z

def Published.P (b : Published) := b.z.sum + (b.charge:ℤ)
def Published.Q (b : Published) := alternating b.z
def Published.R (b : Published) := (b.P:ℝ)/(b.Q:ℝ)

def reference (r : Row) (b : Published) := score r.n r.k b.R ((b.c:ℝ)/b.den)

def aligned (r : Row) (b : Published) : Prop :=
  r.n = b.n ∧ 0 < r.raw ∧ r.raw < r.baseline ∧
  0 < b.P ∧ 0 < b.Q ∧ 0 < b.drop ∧ b.drop < 10^14 ∧
  r.raw*10^14 + b.drop*r.baseline ≤ r.baseline*10^14 ∧
  r.baseline*10^14 < r.raw*10^14 + (b.drop+1)*r.baseline ∧
  checked r.n r.k r.p r.q r.c r.den (r.raw-1) ∧
  checked r.n r.k b.P.toNat b.Q.toNat b.c b.den r.baseline

instance (r : Row) (b : Published) : Decidable (aligned r b) := by unfold aligned; infer_instance

theorem new_value {r : Row} {b : Published} (h : aligned r b) :
    digit (r.raw-1) < proposal r ∧ proposal r < digit r.raw := by
  have v := bracket h.2.2.2.2.2.2.2.2.2.1
  rw [Nat.sub_add_cancel h.2.1] at v
  exact v

theorem old_value {r : Row} {b : Published} (h : aligned r b) :
    digit r.baseline < reference r b ∧ reference r b < digit (r.baseline+1) := by
  obtain ⟨_,_,_,hp,hq,_,_,_,_,_,c⟩ := h
  have v := bracket c
  have ep : (b.P.toNat:ℝ) = b.P := by exact_mod_cast Int.toNat_of_nonneg hp.le
  have eq : (b.Q.toNat:ℝ) = b.Q := by exact_mod_cast Int.toNat_of_nonneg hq.le
  rw [ep,eq] at v
  exact v

theorem decimal_gap {r : Row} {b : Published} (h : aligned r b) :
    proposal r < digit r.raw ∧ digit r.raw < digit r.baseline ∧
      digit r.baseline < reference r b :=
  ⟨(new_value h).2,(div_lt_div_iff_of_pos_right (by norm_num : (0:ℝ) < 10^65)).mpr
    (by exact_mod_cast h.2.2.1), (old_value h).1⟩

theorem margin {r : Row} {b : Published} (h : aligned r b) :
    digit r.raw < (1 - (b.drop:ℝ)/10^14) * reference r b := by
  have ref := (old_value h).1
  obtain ⟨_,_,_,_,_,_,hd,e,_⟩ := h
  have pos : (0:ℝ) < 1-(b.drop:ℝ)/10^14 := sub_pos.mpr
    ((div_lt_one (by norm_num : (0:ℝ) < 10^14)).mpr (by exact_mod_cast hd))
  refine lt_of_le_of_lt ?_ (mul_lt_mul_of_pos_left ref pos)
  have v : (r.raw:ℝ)*10^14 + (b.drop:ℝ)*r.baseline ≤ (r.baseline:ℝ)*10^14 := by
    exact_mod_cast e
  unfold digit
  field_simp
  linarith only [v]

theorem realized {r : Row} {b : Published} (h : aligned r b) (S : Certificate r.n)
    (ratio : S.ratio = (r.p:ℝ)/r.q) (scale : S.a = (r.c:ℝ)/r.den) :
    SpherePackingConstant r.n ≤ ENNReal.ofReal (proposal r) := by
  have al := h.2.2.2.2.2.2.2.2.2.1.2.2
  unfold proposal score
  rw [← ratio,← scale]
  rcases al with ⟨he,_⟩|⟨ho,_⟩
  · rw [ite_eq_left he]
    exact S.even_bound he
  · rw [ite_eq_right (show r.n ≠ 2*r.k by omega), ← S.odd_exact ho,
      mul_div_cancel_right₀ _ Real.pi_pos.ne', Real.sqrt_sq_eq_abs]
    exact (S.odd_bound ho).trans (ENNReal.ofReal_le_ofReal (le_abs_self _))
end
end Shells.Values

#print axioms Shells.Values.margin
#print axioms Shells.Values.realized
