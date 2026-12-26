import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨100000, 100000, 109952, 110915, 109952, 110915⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 4606) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF011P0D
