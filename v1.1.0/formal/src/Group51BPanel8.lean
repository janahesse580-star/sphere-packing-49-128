import Group51BSide

-- N51BF022P1
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1 : Panel := ⟨100000000, 113425000, 100000000, 112399000, 113425000, 114251543⟩
theorem checkF022P1 : (pF022P1.cert 2 2 1 false 5699) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF022P1

-- N51BF022P1D
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨100000000, 113425000, 100000000, 112399000, 113425000, 114251543⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 5689) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF022P1D
