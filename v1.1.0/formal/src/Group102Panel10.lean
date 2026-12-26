import Group102Side

-- N102F022P1D
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨12500000, 13585625, 12500000, 13500000, 13585625, 13643928⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 7274) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF022P1D
