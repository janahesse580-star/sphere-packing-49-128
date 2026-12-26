import PackingBase.Digits

/-! A bit at the top of each packed integer digit detects any borrow. -/
namespace PackingBase.Grid
open Polynomial
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 15000

def span (s k : ℕ) := 2^((s+1)*k)
def half (s k : ℕ) := 2^((s+1)*k-1)
def clear (s v : ℕ) : Prop := ∀ i, v.testBit ((s+1)*i+s) = false

def guards (s : ℕ) : ℕ → ℕ × ℕ
  | 0 => (2^(s+1),2^s)
  | n+1 => let t := guards s n
           (t.1*t.1,t.1*t.2+t.2)

theorem cap (s n : ℕ) : (guards s n).1 = span s (2^n) := by
  induction n with
  | zero => simp [guards,span]
  | succ n ih =>
    simp only [guards,ih,span,pow_succ 2 n,mul_two,mul_add,pow_add]

theorem limit (s n : ℕ) : (guards s n).2 < (guards s n).1 := by
  induction n with
  | zero => simp only [guards, pow_succ]; have := Nat.two_pow_pos s; omega
  | succ n ih =>
    simp only [guards]
    have h := Nat.mul_le_mul_left (guards s n).1 ih
    rw [Nat.mul_succ] at h
    omega

theorem mask (s n i : ℕ) (hi : i < 2^n) :
    (guards s n).2.testBit ((s+1)*i+s) = true := by
  induction n generalizing i with
  | zero =>
    have iz : i = 0 := by simpa only [pow_zero, Nat.lt_one_iff] using hi
    simp [iz,guards]
  | succ n ih =>
    have lim := limit s n
    rw [cap] at lim
    simp only [guards,cap,span]
    rw [Nat.testBit_two_pow_mul_add _ lim]
    rw [pow_succ] at hi
    by_cases a : i < 2^n
    · have m := Nat.mul_le_mul_left (s+1) a
      rw [Nat.mul_succ] at m
      rw [ite_eq_left (by omega)]
      exact ih i a
    · have m := Nat.mul_le_mul_left (s+1) (le_of_not_gt a)
      have u : (s+1)*i+s-(s+1)*2^n = (s+1)*(i-2^n)+s := by
        rw [Nat.mul_sub]; omega
      rw [ite_eq_right (by omega),u]
      exact ih _ (by omega)

def test (s n v : ℕ) : Bool :=
  let t := guards s n
  decide (v < t.1) && decide (v &&& t.2 = 0)

theorem test_clear {s n v : ℕ} (h : test s n v = true) : clear s v := by
  simp only [test,Bool.and_eq_true,decide_eq_true_eq] at h
  intro i
  by_cases hi : i < 2^n
  · have z := congrArg (fun u : ℕ => u.testBit ((s+1)*i+s)) h.2
    simpa only [Nat.testBit_and,mask s n i hi,Bool.and_true,Nat.zero_testBit] using z
  · apply Nat.testBit_lt_two_pow
    apply h.1.trans_le
    rw [cap,span]
    exact Nat.pow_le_pow_right (by decide)
      ((Nat.mul_le_mul_left _ (le_of_not_gt hi)).trans (by omega))

variable {s v : ℕ}

theorem clear.low (h : clear s v) (k : ℕ) : clear s (v % span s k) := by
  intro i
  simp only [span,Nat.testBit_mod_two_pow,h i,Bool.and_false]

theorem clear.high (h : clear s v) (k : ℕ) : clear s (v / span s k) := by
  intro i
  rw [span,Nat.testBit_div_two_pow]
  convert h (i+k) using 2
  ring

theorem clear.bound (h : clear s v) (k : ℕ) : v % span s (k+1) < half s (k+1) := by
  have e : (s+1)*(k+1) = (s+1)*k+s+1 := by ring
  have t := h.low (k+1) k
  by_contra! b
  rw [half,e,Nat.add_sub_cancel] at b
  have u := Nat.mod_lt v (by unfold span; positivity : 0 < span s (k+1))
  have w : v % span s (k+1) < 2^((s+1)*k+s+1) := by rw [← e]; exact u
  exact Bool.noConfusion (t.symm.trans
    (Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt b w))

theorem twice (s k : ℕ) : span s (k+1) = 2*half s (k+1) := by
  have h : 0 < (s+1)*(k+1) := by positivity
  unfold span half
  rw [← pow_succ',Nat.sub_add_cancel h]

end PackingBase.Grid

#print axioms PackingBase.Grid.test_clear
