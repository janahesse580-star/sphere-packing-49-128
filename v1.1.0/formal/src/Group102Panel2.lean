import Group102Side

-- N102F000P0B1
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨25, 25, 26, 27, 25, 27⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 2392) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF000P0B1

-- N102F001P0
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨20000, 20000, 20000, 21600, 21600, 21737⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 4877) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF001P0

-- N102F001P2
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨25, 27, 25, 27, 25, 27⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 2402) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF001P2
