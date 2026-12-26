import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨50000, 55647, 50000, 55149, 50000, 55149⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 4228) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF002P2
