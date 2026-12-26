import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨50000000, 50000000, 55457500, 55732497, 55457500, 55732497⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 6484) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF022P0D
