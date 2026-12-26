import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨50000, 55149, 50000, 55149, 55149, 55647⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 4228) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF011P1D
