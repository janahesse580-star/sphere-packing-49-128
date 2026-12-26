import Group99Side

-- N99F022P0
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0 : Panel := ⟨50000000, 50000000, 54419500, 54656857, 54419500, 54656857⟩
theorem checkF022P0 : (pF022P0.cert 2 2 0 false 7517) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF022P0

-- N99F022P0D
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨50000000, 50000000, 54419500, 54656857, 54419500, 54656857⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 7507) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF022P0D

-- N99F022P1
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1 : Panel := ⟨50000000, 54419500, 50000000, 54070000, 54419500, 54656857⟩
theorem checkF022P1 : (pF022P1.cert 2 2 1 false 7521) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF022P1
