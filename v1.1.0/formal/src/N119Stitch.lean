import N119PanelRules
namespace Shells.Example119
open PackingBase Grid PackingM Set
noncomputable section
open Grid.Expr
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 30000

namespace Box
variable {i j pos : ℕ} {d : Bool} {f l m r p q : ℝ}

theorem cutX (a : Box i j pos d f l m p q) (b : Box i j pos d f m r p q) :
    Box i j pos d f l r p q := by
  intro x hx y hy
  rcases le_total x m with h|h
  · exact a x ⟨hx.1,h⟩ y hy
  · exact b x ⟨h,hx.2⟩ y hy

theorem cutY (a : Box i j pos d f l r p m) (b : Box i j pos d f l r m q) :
    Box i j pos d f l r p q := by
  intro x hx y hy
  rcases le_total y m with h|h
  · exact a x hx y ⟨hy.1,h⟩
  · exact b x hx y ⟨h,hy.2⟩

theorem of_panel {b : Panel} {s : ℕ} (ck : b.cert i j pos d s = true) (h : b.ok)
    (he : b.fraction b.fixed = f ∧ b.fraction b.l = l ∧ b.fraction b.r = r ∧
      b.fraction b.p = p ∧ b.fraction b.q = q) : Box i j pos d f l r p q := by
  obtain ⟨rfl,rfl,rfl,rfl,rfl⟩ := he
  exact Panel.result h ck
end Box
end
end Shells.Example119

#print axioms Shells.Example119.Box.of_panel
