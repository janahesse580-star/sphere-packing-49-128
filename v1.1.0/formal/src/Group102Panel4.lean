import Group102Side

-- N102F011P0B01
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B01 : Panel := ⟨40000, 40000, 43200, 43337, 43337, 43474⟩
theorem checkF011P0B01 : (pF011P0B01.cert 1 1 0 false 5148) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF011P0B01

-- N102F011P0B1
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B1 : Panel := ⟨40000, 40000, 43337, 43474, 43200, 43474⟩
theorem checkF011P0B1 : (pF011P0B1.cert 1 1 0 false 5148) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF011P0B1

-- N102F011P0D
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨20000, 20000, 21600, 21737, 21600, 21737⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 4882) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF011P0D
