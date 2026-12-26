import Group99Side

-- N99F000P0B00000
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00000 : Panel := ⟨40000, 40000, 40000, 40407, 40000, 40814⟩
theorem checkF000P0B00000 : (pF000P0B00000.cert 0 0 0 false 4926) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF000P0B00000

-- N99F000P0B00001
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00001 : Panel := ⟨40000, 40000, 40407, 40814, 40000, 40814⟩
theorem checkF000P0B00001 : (pF000P0B00001.cert 0 0 0 false 4927) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF000P0B00001

-- N99F000P0B0001
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0001 : Panel := ⟨20000, 20000, 20000, 20407, 20407, 20814⟩
theorem checkF000P0B0001 : (pF000P0B0001.cert 0 0 0 false 4679) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF000P0B0001
