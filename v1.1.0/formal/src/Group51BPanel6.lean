import Group51BSide

-- N51BF012P2
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2 : Panel := ⟨100000, 113425, 100000, 112399, 112399, 113425⟩
theorem checkF012P2 : (pF012P2.cert 1 2 2 false 3932) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF012P2

-- N51BF012P2D
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨100000, 113425, 100000, 112399, 112399, 113425⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 3923) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF012P2D

-- N51BF022P0B00
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B00 : Panel := ⟨200000000, 200000000, 226850000, 227676543, 226850000, 227676543⟩
theorem checkF022P0B00 : (pF022P0B00.cert 2 2 0 false 5872) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF022P0B00
