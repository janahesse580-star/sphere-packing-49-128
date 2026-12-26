import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨100000, 109952, 100000, 109952, 109952, 110915⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 4608) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF011P1D
