import Group99Side

-- N99F001P0
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨100000, 100000, 100000, 108140, 108140, 108839⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 5268) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF001P0

-- N99F001P2
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨5000, 5407, 5000, 5407, 5000, 5407⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 4195) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF001P2

-- N99F002P0
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨50000000, 50000000, 50000000, 54070000, 54419500, 54656857⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 7501) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF002P0
