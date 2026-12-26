import Group99Side

-- N99F012P0
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0 : Panel := ⟨50000000, 50000000, 54070000, 54419500, 54419500, 54656857⟩
theorem checkF012P0 : (pF012P0.cert 1 2 0 false 7516) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF012P0

-- N99F012P0D
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨50000000, 50000000, 54070000, 54419500, 54419500, 54656857⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 7506) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF012P0D

-- N99F012P1
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1 : Panel := ⟨50000000, 54070000, 50000000, 54070000, 54419500, 54656857⟩
theorem checkF012P1 : (pF012P1.cert 1 2 1 false 7519) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF012P1
