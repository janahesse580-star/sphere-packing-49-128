import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨50000, 55647, 50000, 55149, 55149, 55647⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 4231) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF012P2D
