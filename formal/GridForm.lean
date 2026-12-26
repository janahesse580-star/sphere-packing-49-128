import GridRing
namespace PackingBase.Grid
open Polynomial
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 15000


def Code.pow (a : Code) (j : ℕ) : Code := ⟨a.value^j,a.mass^j,a.row^j⟩

theorem captures.pow {s k : ℕ} {x y u : ℝ} {a : Code}
    (h : captures s k x y u a) (j : ℕ) : captures s k x y (u^j) (a.pow j) := by
  induction j with
  | zero => simpa [Code.pow,Code.lit] using captures.nat s k x y 1
  | succ j ih => simpa only [Code.pow,Code.mul,pow_succ] using ih.mul h

/-- Bivariate integer expression. -/
inductive Expr where
  | left
  | right
  | lit (z : ℤ)
  | neg (a : Expr)
  | add (a b : Expr)
  | mul (a b : Expr)
  | pow (a : Expr) (m : ℕ)

namespace Expr
noncomputable def val (x y : ℝ) : Expr → ℝ
  | left => x
  | right => y
  | lit z => z
  | neg a => -val x y a
  | add a b => val x y a + val x y b
  | mul a b => val x y a * val x y b
  | pow a j => val x y a ^ j

def code (s k : ℕ) : Expr → Code
  | left => Code.left s
  | right => Code.right s k
  | lit z => Code.lit z
  | neg a => (code s k a).neg
  | add a b => (code s k a).add (code s k b)
  | mul a b => (code s k a).mul (code s k b)
  | pow a j => (code s k a).pow j

theorem sound (s k : ℕ) (x y : ℝ) (e : Expr) : captures s k x y (val x y e) (code s k e) := by
  induction e with
  | left => exact captures.left s k x y
  | right => exact captures.right s k x y
  | lit z => exact captures.lit s k x y z
  | neg _ h => exact h.neg
  | add _ _ h t => exact h.add t
  | mul _ _ h t => exact h.mul t
  | pow _ j h => exact h.pow j

def check (e : Expr) (s k n : ℕ) := approved s k n (code s k e)

theorem nonneg {e : Expr} {s k n : ℕ} (h : check e s k n = true)
    {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ val x y e :=
  positive (sound s k x y e) hx hy h

end Expr
end PackingBase.Grid

#print axioms PackingBase.Grid.Expr.nonneg
