import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF000P0B0000 : Panel := ⟨12500, 12500, 12500, 12811, 12500, 12811⟩
theorem checkF000P0B0000 : (pF000P0B0000.cert 0 0 0 false 3962) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF000P0B0000
