import Group100Side

-- N100F001P0
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨20000, 20000, 20000, 21616, 21616, 21755⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 4721) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF001P0

-- N100F001P2
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨1250, 1351, 1250, 1351, 1250, 1351⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 3728) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF001P2

-- N100F002P0
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨100000000, 100000000, 100000000, 108080000, 108775000, 109246909⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 7783) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF002P0
