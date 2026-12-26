import Group99Side
import Group99Panel0
import Group99Panel1
import Group99Panel2
import Group99Panel3
import Group99Panel4
import Group99Panel5
import Group99Panel6
import Group99Panel7
import Group99Panel8

-- N99Cover000
namespace Shells.Example99
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF000P0B00000 : Box 0 0 0 false 1 1 (40407/40000) 1 (20407/20000) := by
  apply Box.of_panel checkF000P0B00000 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B00000,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B00001 : Box 0 0 0 false 1 (40407/40000) (20407/20000) 1 (20407/20000) := by
  apply Box.of_panel checkF000P0B00001 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B00001,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B0000 : Box 0 0 0 false 1 1 (20407/20000) 1 (20407/20000) :=
  Box.cutX boxF000P0B00000 boxF000P0B00001

theorem boxF000P0B0001 : Box 0 0 0 false 1 1 (20407/20000) (20407/20000) (10407/10000) := by
  apply Box.of_panel checkF000P0B0001 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B0001,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B000 : Box 0 0 0 false 1 1 (20407/20000) 1 (10407/10000) :=
  Box.cutY boxF000P0B0000 boxF000P0B0001

theorem boxF000P0B001 : Box 0 0 0 false 1 (20407/20000) (10407/10000) 1 (10407/10000) := by
  apply Box.of_panel checkF000P0B001 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B001,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B00 : Box 0 0 0 false 1 1 (10407/10000) 1 (10407/10000) :=
  Box.cutX boxF000P0B000 boxF000P0B001

theorem boxF000P0B01 : Box 0 0 0 false 1 1 (10407/10000) (10407/10000) firstCut := by
  apply Box.of_panel checkF000P0B01 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B01,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B0 : Box 0 0 0 false 1 1 (10407/10000) 1 firstCut :=
  Box.cutY boxF000P0B00 boxF000P0B01

theorem boxF000P0B1 : Box 0 0 0 false 1 (10407/10000) firstCut 1 firstCut := by
  apply Box.of_panel checkF000P0B1 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0 : Box 0 0 0 false 1 1 firstCut 1 firstCut :=
  Box.cutX boxF000P0B0 boxF000P0B1

end
end Shells.Example99
#print axioms Shells.Example99.boxF000P0

-- N99Cover001
namespace Shells.Example99
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF001P0 : Box 0 1 0 false 1 1 firstCut firstCut secondCut := by
  apply Box.of_panel checkF001P0 (by decide +kernel)
  norm_num [Panel.fraction,pF001P0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF001P2 : Box 0 1 2 false firstCut 1 firstCut 1 firstCut := by
  apply Box.of_panel checkF001P2 (by decide +kernel)
  norm_num [Panel.fraction,pF001P2,firstCut,secondCut,edge,radiusNum,radiusDen]

end
end Shells.Example99
#print axioms Shells.Example99.boxF001P0

-- N99Cover002
namespace Shells.Example99
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF002P0 : Box 0 2 0 false 1 1 firstCut secondCut edge := by
  apply Box.of_panel checkF002P0 (by decide +kernel)
  norm_num [Panel.fraction,pF002P0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF002P2 : Box 0 2 2 false secondCut 1 firstCut 1 firstCut := by
  apply Box.of_panel checkF002P2 (by decide +kernel)
  norm_num [Panel.fraction,pF002P2,firstCut,secondCut,edge,radiusNum,radiusDen]

end
end Shells.Example99
#print axioms Shells.Example99.boxF002P0

-- N99Cover011
namespace Shells.Example99
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF011P0B0 : Box 1 1 0 false 1 firstCut (216979/200000) firstCut secondCut := by
  apply Box.of_panel checkF011P0B0 (by decide +kernel)
  norm_num [Panel.fraction,pF011P0B0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF011P0B1 : Box 1 1 0 false 1 (216979/200000) secondCut firstCut secondCut := by
  apply Box.of_panel checkF011P0B1 (by decide +kernel)
  norm_num [Panel.fraction,pF011P0B1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF011P0 : Box 1 1 0 false 1 firstCut secondCut firstCut secondCut :=
  Box.cutX boxF011P0B0 boxF011P0B1

theorem boxF011P0D : Box 1 1 0 true 1 firstCut secondCut firstCut secondCut := by
  apply Box.of_panel checkF011P0D (by decide +kernel)
  norm_num [Panel.fraction,pF011P0D,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF011P1 : Box 1 1 1 false firstCut 1 firstCut firstCut secondCut := by
  apply Box.of_panel checkF011P1 (by decide +kernel)
  norm_num [Panel.fraction,pF011P1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF011P1D : Box 1 1 1 true firstCut 1 firstCut firstCut secondCut := by
  apply Box.of_panel checkF011P1D (by decide +kernel)
  norm_num [Panel.fraction,pF011P1D,firstCut,secondCut,edge,radiusNum,radiusDen]

end
end Shells.Example99
#print axioms Shells.Example99.boxF011P0

-- N99Cover012
namespace Shells.Example99
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF012P0 : Box 1 2 0 false 1 firstCut secondCut secondCut edge := by
  apply Box.of_panel checkF012P0 (by decide +kernel)
  norm_num [Panel.fraction,pF012P0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF012P0D : Box 1 2 0 true 1 firstCut secondCut secondCut edge := by
  apply Box.of_panel checkF012P0D (by decide +kernel)
  norm_num [Panel.fraction,pF012P0D,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF012P1 : Box 1 2 1 false firstCut 1 firstCut secondCut edge := by
  apply Box.of_panel checkF012P1 (by decide +kernel)
  norm_num [Panel.fraction,pF012P1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF012P1D : Box 1 2 1 true firstCut 1 firstCut secondCut edge := by
  apply Box.of_panel checkF012P1D (by decide +kernel)
  norm_num [Panel.fraction,pF012P1D,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF012P2 : Box 1 2 2 false secondCut 1 firstCut firstCut secondCut := by
  apply Box.of_panel checkF012P2 (by decide +kernel)
  norm_num [Panel.fraction,pF012P2,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF012P2D : Box 1 2 2 true secondCut 1 firstCut firstCut secondCut := by
  apply Box.of_panel checkF012P2D (by decide +kernel)
  norm_num [Panel.fraction,pF012P2D,firstCut,secondCut,edge,radiusNum,radiusDen]

end
end Shells.Example99
#print axioms Shells.Example99.boxF012P0

-- N99Cover022
namespace Shells.Example99
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF022P0 : Box 2 2 0 false 1 secondCut edge secondCut edge := by
  apply Box.of_panel checkF022P0 (by decide +kernel)
  norm_num [Panel.fraction,pF022P0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF022P0D : Box 2 2 0 true 1 secondCut edge secondCut edge := by
  apply Box.of_panel checkF022P0D (by decide +kernel)
  norm_num [Panel.fraction,pF022P0D,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF022P1 : Box 2 2 1 false secondCut 1 firstCut secondCut edge := by
  apply Box.of_panel checkF022P1 (by decide +kernel)
  norm_num [Panel.fraction,pF022P1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF022P1D : Box 2 2 1 true secondCut 1 firstCut secondCut edge := by
  apply Box.of_panel checkF022P1D (by decide +kernel)
  norm_num [Panel.fraction,pF022P1D,firstCut,secondCut,edge,radiusNum,radiusDen]

end
end Shells.Example99
#print axioms Shells.Example99.boxF022P0

-- N99Rectangles
namespace Shells.Example99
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
end Shells.Example99
#print axioms Shells.Example99.rectangles_verified
