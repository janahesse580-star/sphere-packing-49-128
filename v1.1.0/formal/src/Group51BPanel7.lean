import Group51BSide

-- N51BF022P0B01
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B01 : Panel := ⟨200000000, 200000000, 226850000, 227676543, 227676543, 228503086⟩
theorem checkF022P0B01 : (pF022P0B01.cert 2 2 0 false 5872) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF022P0B01

-- N51BF022P0B1
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B1 : Panel := ⟨200000000, 200000000, 227676543, 228503086, 226850000, 228503086⟩
theorem checkF022P0B1 : (pF022P0B1.cert 2 2 0 false 5872) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF022P0B1

-- N51BF022P0D
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨100000000, 100000000, 113425000, 114251543, 113425000, 114251543⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 5686) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF022P0D
