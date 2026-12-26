import Group100Side

-- N100F012P2
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2 : Panel := ⟨20000, 21755, 20000, 21616, 21616, 21755⟩
theorem checkF012P2 : (pF012P2.cert 1 2 2 false 4741) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF012P2

-- N100F012P2D
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨20000, 21755, 20000, 21616, 21616, 21755⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 4730) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF012P2D

-- N100F022P0B000
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B000 : Panel := ⟨400000000, 400000000, 435100000, 435571909, 435100000, 436043818⟩
theorem checkF022P0B000 : (pF022P0B000.cert 2 2 0 false 8297) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF022P0B000
