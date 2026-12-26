import GridForm
namespace PackingBase.Grid
open Polynomial
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 15000

namespace Examples
open Expr

/-- A positive packed integer with a negative interior coefficient. -/
def borrow : Expr := ((right.pow 2).add (mul left right).neg).add (lit 1)
theorem borrow_value : 0 < (code 9 3 borrow).value := by decide +kernel
theorem borrow_fails : borrow.check 9 3 4 = false := by decide +kernel
theorem cross_fails : ((right.add left.neg).check 9 3 4) = false := by decide +kernel
theorem overflow_fails : ((left.pow 4).check 9 3 4) = false := by decide +kernel
theorem small_fails : ((lit 512).check 9 3 4) = false := by decide +kernel
theorem short_fails : ((right.pow 5).check 9 3 4) = false := by decide +kernel

/-- Multivariate expression with cancellations, no reliance on a sample grid. -/
def nice : Expr := ((left.add right).pow 4).add
  ((lit (-6)).mul ((left.pow 2).mul (right.pow 2)))
theorem nice_passes : nice.check 9 5 5 = true := by decide +kernel
theorem sample {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ (x+y)^4 + (-6)*(x^2*y^2) := by
  simpa [nice,val] using Expr.nonneg nice_passes hx hy

end Examples
end PackingBase.Grid

#print axioms PackingBase.Grid.Examples.sample
