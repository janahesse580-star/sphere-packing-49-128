import Group100Side

-- N100F000P0B00000
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00000 : Panel := ⟨10000, 10000, 10000, 10101, 10000, 10202⟩
theorem checkF000P0B00000 : (pF000P0B00000.cert 0 0 0 false 4459) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF000P0B00000

-- N100F000P0B00001
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00001 : Panel := ⟨10000, 10000, 10101, 10202, 10000, 10202⟩
theorem checkF000P0B00001 : (pF000P0B00001.cert 0 0 0 false 4459) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF000P0B00001

-- N100F000P0B0001
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0001 : Panel := ⟨5000, 5000, 5000, 5101, 5101, 5202⟩
theorem checkF000P0B0001 : (pF000P0B0001.cert 0 0 0 false 4212) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF000P0B0001
