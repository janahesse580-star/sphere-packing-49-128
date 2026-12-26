import GridForm
import N73ToFaces
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 30000

open Grid.Expr

/-- Homogeneous polynomial evaluation. Coefficients are in ascending order. -/
def homog (a b : Expr) : List ℤ → Expr
  | [] => lit 0
  | z::t => ((lit z).mul (b.pow t.length)).add (a.mul (homog a b t))

/-- A side represents l/(T u), where T is shared by the entire face. -/
structure Side where
  l : Expr
  u : Expr

def Side.fixed (t : ℕ) : Side := ⟨lit t, lit 1⟩
def Side.moving (v : Expr) (l r : ℕ) : Side := ⟨(lit l).add ((lit r).mul v),(lit 1).add v⟩
def Side.divisor (T : ℕ) (a : Side) := (lit T).mul a.u
def Side.top (T : ℕ) (a : Side) := (a.l.pow 29).mul (homog a.l (a.divisor T) Nvals)
def Side.bot (T : ℕ) (a : Side) :=
  ((a.divisor T).pow 4).mul (homog a.l (a.divisor T) Dvals)

def Side.coord (a b c : Side) := (a.l.mul b.u).mul c.u

def polar (a b c : Expr) (w : List ℤ) :=
  homog (((a.pow 2).add (b.pow 2)).add (c.pow 2).neg) (((lit 2).mul a).mul b) w

def summand (T i j : ℕ) (a b c : Side) : Expr :=
  let g := polar (a.coord b c) (b.coord a c) (c.coord a b) (angularCoeffs.pick i j)
  (g.mul (c.top T)).mul ((a.bot T).mul (b.bot T))

def face (T i j : ℕ) (drop : Bool) (a b c : Side) : Expr :=
  let e := (summand T 0 i a b c).add (summand T 0 j a c b)
  (if drop then e else e.add (summand T i j b c a)).neg

/-- Rational boxes, one fixed side. -/
structure Panel where
  T : ℕ
  fixed : ℕ
  l : ℕ
  r : ℕ
  p : ℕ
  q : ℕ

namespace Panel
def A (b : Panel) := Side.fixed b.fixed
def B (b : Panel) := Side.moving left b.l b.r
def C (b : Panel) := Side.moving right b.p b.q

def expr (b : Panel) (i j pos : ℕ) (drop : Bool) :=
  if pos = 0 then face b.T i j drop b.A b.B b.C
  else if pos = 1 then face b.T i j drop b.B b.A b.C
  else face b.T i j drop b.B b.C b.A

def cert (b : Panel) (i j pos : ℕ) (drop : Bool) (s : ℕ) :=
  (b.expr i j pos drop).check s 111 14
end Panel
end Shells.Example73
#print axioms Shells.Example73.Panel.cert
