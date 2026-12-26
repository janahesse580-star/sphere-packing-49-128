import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨50000, 53929, 50000, 53620, 50000, 53620⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 5599) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF002P2
