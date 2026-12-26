import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨6250, 6250, 6561, 6872, 6250, 6872⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 3760) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF000P0B1
