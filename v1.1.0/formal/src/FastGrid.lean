import GridForm

/-! Balanced evaluation of an ascending homogeneous series. Two evaluation orders
yield the same real value, for arbitrary coefficients and arbitrary inputs. -/
namespace PackingBase.Grid.Fast
open PackingBase Grid Grid.Expr
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 25000
noncomputable section

def plain (a b : Expr) : List ℤ → Expr
  | [] => lit 0
  | z::t => ((lit z).mul (b.pow t.length)).add (a.mul (plain a b t))

def tree (a b : Expr) : ℕ → List ℤ → Expr
  | 0, cs => plain a b cs
  | d+1, cs =>
    if cs.length ≤ 2 then plain a b cs else
    let l := cs.take (cs.length / 2)
    let r := cs.drop (cs.length / 2)
    ((tree a b d l).mul (b.pow r.length)).add ((a.pow l.length).mul (tree a b d r))

theorem concat (a b : Expr) (x y : ℝ) (l r : List ℤ) :
    val x y (plain a b (l ++ r)) =
      val x y (plain a b l) * (val x y b)^r.length +
      (val x y a)^l.length * val x y (plain a b r) := by
  induction l with
  | nil => simp [plain,val]
  | cons z zs ih =>
    simp only [List.cons_append,plain,val,List.length_append,List.length_cons]
    rw [ih,pow_add,pow_succ]
    ring

theorem agreement (a b : Expr) (x y : ℝ) (depth : ℕ) (cs : List ℤ) :
    val x y (tree a b depth cs) = val x y (plain a b cs) := by
  induction depth generalizing cs with
  | zero => rfl
  | succ d ih =>
    rw [tree]
    split
    · rfl
    · simp only [val,ih,← concat,List.take_append_drop]

end
end PackingBase.Grid.Fast
#print axioms PackingBase.Grid.Fast.agreement
