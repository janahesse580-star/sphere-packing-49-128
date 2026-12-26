import Group100Side

-- N100F012P0D
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨100000000, 100000000, 108080000, 108775000, 108775000, 109246909⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 7787) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF012P0D

-- N100F012P1
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1 : Panel := ⟨100000000, 108080000, 100000000, 108080000, 108775000, 109246909⟩
theorem checkF012P1 : (pF012P1.cert 1 2 1 false 7801) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF012P1

-- N100F012P1D
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨100000000, 108080000, 100000000, 108080000, 108775000, 109246909⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 7789) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF012P1D
