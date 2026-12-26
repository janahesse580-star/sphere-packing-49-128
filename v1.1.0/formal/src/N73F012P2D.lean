import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨20000, 22164, 20000, 21973, 21973, 22164⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 4233) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF012P2D
