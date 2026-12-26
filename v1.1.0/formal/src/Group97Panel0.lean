import Group97Side

-- N97F000P0B00000
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00000 : Panel := ⟨80000, 80000, 80000, 80823, 80000, 81646⟩
theorem checkF000P0B00000 : (pF000P0B00000.cert 0 0 0 false 5159) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF000P0B00000

-- N97F000P0B00001
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00001 : Panel := ⟨80000, 80000, 80823, 81646, 80000, 81646⟩
theorem checkF000P0B00001 : (pF000P0B00001.cert 0 0 0 false 5160) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF000P0B00001

-- N97F000P0B0001
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0001 : Panel := ⟨40000, 40000, 40000, 40823, 40823, 41646⟩
theorem checkF000P0B0001 : (pF000P0B0001.cert 0 0 0 false 4912) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF000P0B0001
