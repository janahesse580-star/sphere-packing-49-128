import Group97Side

-- N97F002P2
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨100000, 108957, 100000, 108230, 100000, 108230⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 5257) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF002P2

-- N97F011P0B0
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B0 : Panel := ⟨200000, 200000, 216460, 217187, 216460, 217914⟩
theorem checkF011P0B0 : (pF011P0B0.cert 1 1 0 false 5514) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF011P0B0

-- N97F011P0B1
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B1 : Panel := ⟨200000, 200000, 217187, 217914, 216460, 217914⟩
theorem checkF011P0B1 : (pF011P0B1.cert 1 1 0 false 5514) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF011P0B1
