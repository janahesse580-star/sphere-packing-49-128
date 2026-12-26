import Group51ASide

-- N51AF022P0B1
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B1 : Panel := ⟨200000000, 200000000, 227733543, 228503086, 226964000, 228503086⟩
theorem checkF022P0B1 : (pF022P0B1.cert 2 2 0 false 5864) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF022P0B1

-- N51AF022P0D
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨100000000, 100000000, 113482000, 114251543, 113482000, 114251543⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 5678) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF022P0D

-- N51AF022P1
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1 : Panel := ⟨100000000, 113482000, 100000000, 112399000, 113482000, 114251543⟩
theorem checkF022P1 : (pF022P1.cert 2 2 1 false 5691) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF022P1
