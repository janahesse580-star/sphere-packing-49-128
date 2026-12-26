import Group51ASide

-- N51AF002P0
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨100000000, 100000000, 100000000, 112399000, 113482000, 114251543⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 5672) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF002P0

-- N51AF002P2
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨100000, 113482, 100000, 112399, 100000, 112399⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 3912) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF002P2

-- N51AF011P0B0
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B0 : Panel := ⟨200000, 200000, 224798, 225881, 224798, 226964⟩
theorem checkF011P0B0 : (pF011P0B0.cert 1 1 0 false 4094) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF011P0B0
