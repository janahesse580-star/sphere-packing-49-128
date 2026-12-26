import Group97Side

-- N97F001P0
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨100000, 100000, 100000, 108230, 108230, 108957⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 5252) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF001P0

-- N97F001P2
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨10000, 10823, 10000, 10823, 10000, 10823⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 4427) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF001P2

-- N97F002P0
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨20000000, 20000000, 20000000, 21646000, 21791400, 21887759⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 7157) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF002P0
