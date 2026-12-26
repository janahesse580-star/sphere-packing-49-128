import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨100000, 100000, 105149, 110298, 100000, 110298⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 4417) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF000P0B1
