import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨2500, 2681, 2500, 2681, 2500, 2681⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 4383) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF001P2
