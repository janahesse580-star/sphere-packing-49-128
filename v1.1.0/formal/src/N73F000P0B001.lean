import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨80000, 80000, 81973, 83946, 80000, 83946⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 4647) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF000P0B001
