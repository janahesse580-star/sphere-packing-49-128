import Group99Side

-- N99F002P2
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨100000, 108839, 100000, 108140, 100000, 108140⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 5272) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF002P2

-- N99F011P0B0
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B0 : Panel := ⟨200000, 200000, 216280, 216979, 216280, 217678⟩
theorem checkF011P0B0 : (pF011P0B0.cert 1 1 0 false 5531) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF011P0B0

-- N99F011P0B1
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B1 : Panel := ⟨200000, 200000, 216979, 217678, 216280, 217678⟩
theorem checkF011P0B1 : (pF011P0B1.cert 1 1 0 false 5531) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF011P0B1
