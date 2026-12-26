import Group99Side

-- N99F012P1D
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨50000000, 54070000, 50000000, 54070000, 54419500, 54656857⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 7508) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF012P1D

-- N99F012P2
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2 : Panel := ⟨100000, 108839, 100000, 108140, 108140, 108839⟩
theorem checkF012P2 : (pF012P2.cert 1 2 2 false 5287) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF012P2

-- N99F012P2D
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨100000, 108839, 100000, 108140, 108140, 108839⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 5276) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF012P2D
