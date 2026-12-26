import Group97Side

-- N97F000P0B001
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨40000, 40000, 40823, 41646, 40000, 41646⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 4913) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF000P0B001

-- N97F000P0B01
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨20000, 20000, 20000, 20823, 20823, 21646⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 4666) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF000P0B01

-- N97F000P0B1
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨20000, 20000, 20823, 21646, 20000, 21646⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 4668) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF000P0B1
