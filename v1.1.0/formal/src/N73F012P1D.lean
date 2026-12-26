import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨100000000, 109865000, 100000000, 109865000, 110820000, 111365161⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 6899) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF012P1D
