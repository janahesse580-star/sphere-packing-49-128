import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨6250, 6250, 6250, 6561, 6561, 6872⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 3758) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF000P0B01
