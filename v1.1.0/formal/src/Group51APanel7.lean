import Group51ASide

-- N51AF012P2D
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨100000, 113482, 100000, 112399, 112399, 113482⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 3915) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF012P2D

-- N51AF022P0B00
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B00 : Panel := ⟨200000000, 200000000, 226964000, 227733543, 226964000, 227733543⟩
theorem checkF022P0B00 : (pF022P0B00.cert 2 2 0 false 5864) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF022P0B00

-- N51AF022P0B01
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B01 : Panel := ⟨200000000, 200000000, 226964000, 227733543, 227733543, 228503086⟩
theorem checkF022P0B01 : (pF022P0B01.cert 2 2 0 false 5864) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF022P0B01
