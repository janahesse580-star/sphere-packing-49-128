import Group51ASide

-- N51AF022P1D
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨100000000, 113482000, 100000000, 112399000, 113482000, 114251543⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 5681) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF022P1D
