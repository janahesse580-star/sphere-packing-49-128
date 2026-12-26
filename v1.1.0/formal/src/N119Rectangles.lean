import N119Cover000
import N119Cover001
import N119Cover002
import N119Cover011
import N119Cover012
import N119Cover022
namespace Shells.Example119
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem rectangles_verified : Rectangles where
  first := by
    intro i j hij hj u hu v hv
    have casesIJ : (i = 0 ∧ j = 0) ∨ (i = 0 ∧ j = 1) ∨ (i = 0 ∧ j = 2) ∨ (i = 1 ∧ j = 1) ∨ (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 2) := by omega
    rcases casesIJ with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact ⟨boxF000P0 u hu v hv, fun h => False.elim (h rfl)⟩
    · exact ⟨boxF001P0 u hu v hv, fun h => False.elim (h rfl)⟩
    · exact ⟨boxF002P0 u hu v hv, fun h => False.elim (h rfl)⟩
    · exact ⟨boxF011P0 u hu v hv, fun _ => boxF011P0D u hu v hv⟩
    · exact ⟨boxF012P0 u hu v hv, fun _ => boxF012P0D u hu v hv⟩
    · exact ⟨boxF022P0 u hu v hv, fun _ => boxF022P0D u hu v hv⟩
  second := by
    intro i j hij hj hi u hu v hv
    have casesIJ : (i = 1 ∧ j = 1) ∨ (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 2) := by omega
    rcases casesIJ with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact ⟨boxF011P1 u hu v hv, fun _ => boxF011P1D u hu v hv⟩
    · exact ⟨boxF012P1 u hu v hv, fun _ => boxF012P1D u hu v hv⟩
    · exact ⟨boxF022P1 u hu v hv, fun _ => boxF022P1D u hu v hv⟩
  third := by
    intro i j hij hj u hu v hv
    have casesIJ : (i = 0 ∧ j = 1) ∨ (i = 0 ∧ j = 2) ∨ (i = 1 ∧ j = 2) := by omega
    rcases casesIJ with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact ⟨boxF001P2 u hu v hv, fun h => False.elim (h rfl)⟩
    · exact ⟨boxF002P2 u hu v hv, fun h => False.elim (h rfl)⟩
    · exact ⟨boxF012P2 u hu v hv, fun _ => boxF012P2D u hu v hv⟩
end
end Shells.Example119
#print axioms Shells.Example119.rectangles_verified
