import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨5000, 5000, 5181, 5362, 5000, 5362⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 4655) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF000P0B1
