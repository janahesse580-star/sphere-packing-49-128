import Group102Side

-- N102F002P0
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨12500000, 12500000, 12500000, 13500000, 13585625, 13643928⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 7266) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF002P0

-- N102F002P2
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨20000, 21737, 20000, 21600, 20000, 21600⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 4882) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF002P2

-- N102F011P0B00
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B00 : Panel := ⟨40000, 40000, 43200, 43337, 43200, 43337⟩
theorem checkF011P0B00 : (pF011P0B00.cert 1 1 0 false 5148) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF011P0B00
