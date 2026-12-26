import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨50000, 50000, 53620, 53929, 53620, 53929⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 5600) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF011P0D
