import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨40000, 40000, 41973, 43946, 40000, 43946⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 4434) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF000P0B1
