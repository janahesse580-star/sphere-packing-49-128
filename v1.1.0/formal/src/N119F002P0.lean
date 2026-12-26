import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨10000000, 10000000, 10000000, 10724000, 10785800, 10828037⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 7744) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF002P0
