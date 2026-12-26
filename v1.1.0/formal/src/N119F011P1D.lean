import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨50000, 53620, 50000, 53620, 53620, 53929⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 5602) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF011P1D
