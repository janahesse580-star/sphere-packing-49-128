import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2 : Panel := ⟨50000, 55647, 50000, 55149, 55149, 55647⟩
theorem checkF012P2 : (pF012P2.cert 1 2 2 false 4240) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF012P2
