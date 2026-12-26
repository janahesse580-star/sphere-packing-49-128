import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨20000, 21973, 20000, 21973, 21973, 22164⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 4239) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF011P1
