import Group97Side

-- N97F022P0B0000
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B0000 : Panel := ⟨80000000, 80000000, 87165600, 87261959, 87165600, 87261959⟩
theorem checkF022P0B0000 : (pF022P0B0000.cert 2 2 0 false 7670) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF022P0B0000

-- N97F022P0B0001
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B0001 : Panel := ⟨80000000, 80000000, 87165600, 87261959, 87261959, 87358318⟩
theorem checkF022P0B0001 : (pF022P0B0001.cert 2 2 0 false 7671) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF022P0B0001

-- N97F022P0B001
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B001 : Panel := ⟨80000000, 80000000, 87261959, 87358318, 87165600, 87358318⟩
theorem checkF022P0B001 : (pF022P0B001.cert 2 2 0 false 7671) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF022P0B001
