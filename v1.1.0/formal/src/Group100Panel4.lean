import Group100Side

-- N100F011P1
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨20000, 21616, 20000, 21616, 21616, 21755⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 4739) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF011P1

-- N100F011P1D
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨20000, 21616, 20000, 21616, 21616, 21755⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 4728) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF011P1D

-- N100F012P0
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0 : Panel := ⟨100000000, 100000000, 108080000, 108775000, 108775000, 109246909⟩
theorem checkF012P0 : (pF012P0.cert 1 2 0 false 7797) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF012P0
