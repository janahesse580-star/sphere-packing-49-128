import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨50000, 50000, 50000, 53620, 53620, 53929⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 5595) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF001P0
