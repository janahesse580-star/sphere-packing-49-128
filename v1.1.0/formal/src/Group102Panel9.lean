import Group102Side

-- N102F022P0B1
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B1 : Panel := ⟨25000000, 25000000, 27229553, 27287856, 27171250, 27287856⟩
theorem checkF022P0B1 : (pF022P0B1.cert 2 2 0 false 7539) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF022P0B1

-- N102F022P0D
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨12500000, 12500000, 13585625, 13643928, 13585625, 13643928⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 7272) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF022P0D

-- N102F022P1
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1 : Panel := ⟨12500000, 13585625, 12500000, 13500000, 13585625, 13643928⟩
theorem checkF022P1 : (pF022P1.cert 2 2 1 false 7286) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF022P1
