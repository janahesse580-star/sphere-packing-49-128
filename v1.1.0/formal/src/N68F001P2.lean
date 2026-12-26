import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨50000, 55149, 50000, 55149, 50000, 55149⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 4224) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF001P2
