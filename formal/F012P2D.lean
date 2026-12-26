import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨100000, 110915, 100000, 109952, 109952, 110915⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 4611) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF012P2D
