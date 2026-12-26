import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨50000000, 54976000, 50000000, 54976000, 55457500, 55732497⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 6484) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF012P1D
