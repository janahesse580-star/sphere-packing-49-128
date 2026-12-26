import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨4000000, 4000000, 4451760, 4474543, 4451760, 4474543⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 5501) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF022P0D
