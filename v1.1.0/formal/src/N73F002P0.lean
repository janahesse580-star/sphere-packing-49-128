import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨100000000, 100000000, 100000000, 109865000, 110820000, 111365161⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 6893) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF002P0
