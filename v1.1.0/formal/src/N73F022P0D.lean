import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨100000000, 100000000, 110820000, 111365161, 110820000, 111365161⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 6899) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF022P0D
