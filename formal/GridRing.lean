import GridSign
namespace PackingBase.Grid
open Polynomial
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 15000


namespace Code
def left (s : ℕ) : Code := ⟨span s 1,1,span s 1⟩
def right (s k : ℕ) : Code := ⟨span s (k+1),1,1⟩
def lit (z : ℤ) : Code := ⟨z,z.natAbs,z.natAbs⟩
def neg (a : Code) : Code := ⟨-a.value,a.mass,a.row⟩
def add (a b : Code) : Code := ⟨a.value+b.value,a.mass+b.mass,a.row+b.row⟩
def mul (a b : Code) : Code := ⟨a.value*b.value,a.mass*b.mass,a.row*b.row⟩
end Code

namespace captures
variable {s k : ℕ} {x y u v : ℝ} {a b : Code}

theorem left (s k : ℕ) (x y : ℝ) : captures s k x y x (Code.left s) := by
  refine ⟨C X,0,?_⟩
  simp [atNat,atReal,Code.left]

theorem right (s k : ℕ) (x y : ℝ) : captures s k x y y (Code.right s k) := by
  refine ⟨X,0,?_⟩
  simp [atNat,atReal,Code.right]

theorem nat (s k : ℕ) (x y : ℝ) (z : ℕ) : captures s k x y z (Code.lit z) := by
  refine ⟨z,0,?_⟩
  simp [Code.lit]

theorem neg (p : captures s k x y u a) : captures s k x y (-u) a.neg := by
  obtain ⟨f,g,h₀,h₁,h₂,h₃⟩ := p
  refine ⟨g,f,?_⟩
  simp only [Code.neg,← h₀,← h₁,← h₂,← h₃,neg_sub,add_comm,and_self]

theorem lit (s k : ℕ) (x y : ℝ) (z : ℤ) : captures s k x y z (Code.lit z) := by
  cases z with
  | ofNat z => simpa using nat s k x y z
  | negSucc z =>
    rw [show Code.lit (Int.negSucc z) = (Code.lit ((z+1:ℕ):ℤ)).neg by rfl]
    simpa [Int.negSucc_eq] using (nat s k x y (z+1)).neg

theorem add (p : captures s k x y u a) (q : captures s k x y v b) :
    captures s k x y (u+v) (a.add b) := by
  obtain ⟨f,g,h₀,h₁,h₂,h₃⟩ := p
  obtain ⟨r,t,e₀,e₁,e₂,e₃⟩ := q
  refine ⟨f+r,g+t,?_⟩
  simp only [Code.add,← h₀,← h₁,← h₂,← h₃,← e₀,← e₁,← e₂,← e₃,map_add,Nat.cast_add]
  exact ⟨by ring,by ring,by ring,by ring⟩

theorem mul (p : captures s k x y u a) (q : captures s k x y v b) :
    captures s k x y (u*v) (a.mul b) := by
  obtain ⟨f,g,h₀,h₁,h₂,h₃⟩ := p
  obtain ⟨r,t,e₀,e₁,e₂,e₃⟩ := q
  refine ⟨f*r+g*t,f*t+g*r,?_⟩
  simp only [Code.mul,← h₀,← h₁,← h₂,← h₃,← e₀,← e₁,← e₂,← e₃,map_add,map_mul,Nat.cast_add,Nat.cast_mul]
  exact ⟨by ring,by ring,by ring,by ring⟩
end captures
end PackingBase.Grid

#print axioms PackingBase.Grid.captures.mul
