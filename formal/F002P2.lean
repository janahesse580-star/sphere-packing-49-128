import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨100000, 110915, 100000, 109952, 100000, 109952⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 4607) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF002P2
