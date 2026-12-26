import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨4000000, 4451760, 4000000, 4411920, 4451760, 4474543⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 5503) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF022P1D
