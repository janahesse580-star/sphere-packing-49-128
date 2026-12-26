import Group51BSide

-- N51BF001P2
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨100000, 112399, 100000, 112399, 100000, 112399⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 3917) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF001P2

-- N51BF002P0
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨100000000, 100000000, 100000000, 112399000, 113425000, 114251543⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 5680) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF002P0

-- N51BF002P2
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨100000, 113425, 100000, 112399, 100000, 112399⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 3919) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF002P2
