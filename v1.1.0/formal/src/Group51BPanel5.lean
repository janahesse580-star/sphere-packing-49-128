import Group51BSide

-- N51BF012P0D
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨100000000, 100000000, 112399000, 113425000, 113425000, 114251543⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 5685) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF012P0D

-- N51BF012P1
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1 : Panel := ⟨100000000, 112399000, 100000000, 112399000, 113425000, 114251543⟩
theorem checkF012P1 : (pF012P1.cert 1 2 1 false 5696) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF012P1

-- N51BF012P1D
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨100000000, 112399000, 100000000, 112399000, 113425000, 114251543⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 5687) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF012P1D
