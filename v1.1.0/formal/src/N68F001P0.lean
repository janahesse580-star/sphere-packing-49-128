import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨50000, 50000, 50000, 55149, 55149, 55647⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 4221) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF001P0
