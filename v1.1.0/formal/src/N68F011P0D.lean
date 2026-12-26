import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨50000, 50000, 55149, 55647, 55149, 55647⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 4226) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF011P0D
