import GridOrder
namespace PackingBase.Grid
open Polynomial
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 15000


theorem uni {s : ℕ} {x : ℝ} (hx : 0 ≤ x) :
    correct s (evalRingHom 1) (evalRingHom (span s 1)) (eval₂RingHom (Nat.castRingHom ℝ) x) := by
  intro p q v hp hq he hc
  exact lift (basic s) hx (p:=p) (q:=q) (k:=0) hp hq hp hq he hc

abbrev Bi := Polynomial (Polynomial ℕ)

noncomputable section

def atNat (x y : ℕ) : Bi →+* ℕ := eval₂RingHom (evalRingHom x) y
def atReal (x y : ℝ) : Bi →+* ℝ := eval₂RingHom (eval₂RingHom (Nat.castRingHom ℝ) x) y

end

theorem bi {s k v : ℕ} {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) {p q : Bi}
    (hs : atNat 1 1 p < half s 1) (ht : atNat 1 1 q < half s 1)
    (hp : atNat (span s 1) 1 p < half s (k+1)) (hq : atNat (span s 1) 1 q < half s (k+1))
    (he : atNat (span s 1) (span s (k+1)) p = atNat (span s 1) (span s (k+1)) q + v)
    (hc : clear s v) : atReal x y q ≤ atReal x y p :=
  lift (uni hx) hy (p:=p) (q:=q) (k:=k) hs ht hp hq he hc

structure Code where
  value : ℤ
  mass : ℕ
  row : ℕ

def captures (s k : ℕ) (x y a : ℝ) (c : Code) :=
  ∃ p q : Bi,
    atNat 1 1 p + atNat 1 1 q = c.mass ∧
    atNat (span s 1) 1 p + atNat (span s 1) 1 q = c.row ∧
    (atNat (span s 1) (span s (k+1)) p : ℤ) - atNat (span s 1) (span s (k+1)) q = c.value ∧
    atReal x y p - atReal x y q = a

def approved (s k n : ℕ) (c : Code) :=
  decide (0 ≤ c.value) && decide (c.mass < half s 1) && decide (c.row < half s (k+1)) &&
    test s n c.value.toNat

theorem positive {s k n : ℕ} {x y a : ℝ} {c : Code} (h : captures s k x y a c)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (v : approved s k n c = true) : 0 ≤ a := by
  simp only [approved, Bool.and_eq_true,decide_eq_true_eq] at v
  rcases v with ⟨⟨⟨z,m⟩,r⟩,g⟩
  obtain ⟨p,q,hm,hr,he,ha⟩ := h
  rw [← ha]
  apply sub_nonneg.mpr
  exact bi hx hy (s:=s) (k:=k) (p:=p) (q:=q) (by omega) (by omega) (by omega) (by omega)
    (by omega) (test_clear g)
end PackingBase.Grid

#print axioms PackingBase.Grid.positive
