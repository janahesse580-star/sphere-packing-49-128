import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨50000000, 55457500, 50000000, 54976000, 55457500, 55732497⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 6486) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF022P1D
