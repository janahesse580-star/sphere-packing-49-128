import Group99Side

-- N99F022P1D
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨50000000, 54419500, 50000000, 54070000, 54419500, 54656857⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 7509) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF022P1D
