import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨100000, 100000, 100000, 109952, 109952, 110915⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 4601) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF001P0
