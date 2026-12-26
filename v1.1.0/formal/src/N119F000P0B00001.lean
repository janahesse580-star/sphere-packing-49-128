import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00001 : Panel := ⟨20000, 20000, 20181, 20362, 20000, 20362⟩
theorem checkF000P0B00001 : (pF000P0B00001.cert 0 0 0 false 5211) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF000P0B00001
