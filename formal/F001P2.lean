import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨3125, 3436, 3125, 3436, 3125, 3436⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 3559) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF001P2
