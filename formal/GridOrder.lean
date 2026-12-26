import GuardBits

/-! Reading one block of digits at a time. The lemma for polynomials applies
first to integer coefficients, then to polynomial coefficients. -/
namespace PackingBase.Grid
open Polynomial
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 15000


theorem strip {s k v a b p q : ℕ} (hv : clear s v) (ha : a < half s (k+1))
    (hb : b < half s (k+1)) (e : p * span s (k+1) + a = q * span s (k+1) + b + v) :
    a = b + v % span s (k+1) ∧ p = q + v / span s (k+1) := by
  have d := twice s k
  have pos : 0 < span s (k+1) := by unfold span; positivity
  have z := hv.bound k
  have h : b + v % span s (k+1) < span s (k+1) := by omega
  have t : p * span s (k+1) + a =
      (q + v / span s (k+1)) * span s (k+1) + (b + v % span s (k+1)) := by
    rw [e,add_mul,mul_comm (v / span s (k+1))]
    have g := Nat.mod_add_div v (span s (k+1))
    omega
  have m := congrArg (· % span s (k+1)) t
  simp only [Nat.mul_add_mod_self_right, Nat.mod_eq_of_lt h, Nat.mod_eq_of_lt (show a < span s (k+1) by omega)] at m
  rw [m] at t
  exact ⟨m,Nat.eq_of_mul_eq_mul_right pos (Nat.add_right_cancel t)⟩

variable {R S : Type} [CommSemiring R] [CommSemiring S]

theorem splitAtZero (f : R →+* S) (x : S) (p : R[X]) :
    p.eval₂ f x = p.divX.eval₂ f x * x + f (p.coeff 0) := by
  have h := congrArg (Polynomial.eval₂ f x) (divX_mul_X_add p)
  simpa only [eval₂_add,eval₂_mul,eval₂_X,eval₂_C] using h.symm

theorem splitMass {f : R →+* ℕ} {p : R[X]} {n : ℕ} (h : p.eval₂ f 1 < n) :
    f (p.coeff 0) < n ∧ p.divX.eval₂ f 1 < n := by
  rw [splitAtZero,mul_one] at h
  omega

def correct (s : ℕ) (small big : R →+* ℕ) (real : R →+* ℝ) :=
  ∀ a b v, small a < half s 1 → small b < half s 1 →
    big a = big b + v → clear s v → real b ≤ real a

theorem lift {s : ℕ} {small big : R →+* ℕ} {real : R →+* ℝ} (good : correct s small big real)
    {x : ℝ} (hx : 0 ≤ x) {p q : R[X]} {k v : ℕ}
    (hs : p.eval₂ small 1 < half s 1) (ht : q.eval₂ small 1 < half s 1)
    (hp : p.eval₂ big 1 < half s (k+1)) (hq : q.eval₂ big 1 < half s (k+1))
    (he : p.eval₂ big (span s (k+1)) = q.eval₂ big (span s (k+1)) + v)
    (hc : clear s v) : q.eval₂ real x ≤ p.eval₂ real x := by
  let n := max p.natDegree q.natDegree + 1
  have hN : ∀ i, n ≤ i → p.coeff i = q.coeff i := by
    intro i hi
    dsimp only [n] at hi
    rw [coeff_eq_zero_of_natDegree_lt (by omega : p.natDegree < i),
      coeff_eq_zero_of_natDegree_lt (by omega : q.natDegree < i)]
  clear_value n
  induction n generalizing p q v with
  | zero =>
    have pq : p = q := by ext i; exact hN i (Nat.zero_le _)
    rw [pq]
  | succ n ih =>
    rw [splitAtZero,splitAtZero big _ q] at he
    obtain ⟨first,tail⟩ := strip hc (splitMass hp).1 (splitMass hq).1 he
    have lo := good _ _ _ (splitMass hs).1 (splitMass ht).1 first (hc.low _)
    have hi := ih (splitMass hs).2 (splitMass ht).2 (splitMass hp).2 (splitMass hq).2
      tail (hc.high _) (fun i h => by rw [coeff_divX,coeff_divX]; exact hN _ (Nat.succ_le_succ h))
    rw [splitAtZero real x q, splitAtZero real x p]
    exact add_le_add (mul_le_mul_of_nonneg_right hi hx) lo

theorem basic (s : ℕ) : correct s (RingHom.id ℕ) (RingHom.id ℕ) (Nat.castRingHom ℝ) := by
  intro a b v _ _ e _
  change a = b + v at e
  rw [e]
  simp

end PackingBase.Grid

#print axioms PackingBase.Grid.lift
