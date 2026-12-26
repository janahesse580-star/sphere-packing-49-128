import Group51BSide

-- N51BF011P1
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨100000, 112399, 100000, 112399, 112399, 113425⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 3930) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF011P1

-- N51BF011P1D
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨100000, 112399, 100000, 112399, 112399, 113425⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 3921) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF011P1D

-- N51BF012P0
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0 : Panel := ⟨100000000, 100000000, 112399000, 113425000, 113425000, 114251543⟩
theorem checkF012P0 : (pF012P0.cert 1 2 0 false 5692) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF012P0
