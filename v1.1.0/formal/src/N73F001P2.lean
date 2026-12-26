import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨20000, 21973, 20000, 21973, 20000, 21973⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 4226) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF001P2
