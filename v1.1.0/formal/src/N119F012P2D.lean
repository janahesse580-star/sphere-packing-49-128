import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨50000, 53929, 50000, 53620, 53620, 53929⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 5603) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF012P2D
