import Group102Side

-- N102F012P0D
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨12500000, 12500000, 13500000, 13585625, 13585625, 13643928⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 7271) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF012P0D

-- N102F012P1
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1 : Panel := ⟨12500000, 13500000, 12500000, 13500000, 13585625, 13643928⟩
theorem checkF012P1 : (pF012P1.cert 1 2 1 false 7284) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF012P1

-- N102F012P1D
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨12500000, 13500000, 12500000, 13500000, 13585625, 13643928⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 7273) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF012P1D
