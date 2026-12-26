import Group102Side

-- N102F011P1
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨20000, 21600, 20000, 21600, 21600, 21737⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 4895) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF011P1

-- N102F011P1D
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨20000, 21600, 20000, 21600, 21600, 21737⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 4884) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF011P1D

-- N102F012P0
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0 : Panel := ⟨12500000, 12500000, 13500000, 13585625, 13585625, 13643928⟩
theorem checkF012P0 : (pF012P0.cert 1 2 0 false 7280) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF012P0
