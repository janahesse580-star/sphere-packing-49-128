import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0 : Panel := ⟨20000, 20000, 21973, 22164, 21973, 22164⟩
theorem checkF011P0 : (pF011P0.cert 1 1 0 false 4235) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF011P0
