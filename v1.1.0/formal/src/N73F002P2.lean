import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨20000, 22164, 20000, 21973, 20000, 21973⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 4229) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF002P2
