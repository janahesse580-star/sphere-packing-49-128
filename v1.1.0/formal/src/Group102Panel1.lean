import Group102Side

-- N102F000P0B0001
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0001 : Panel := ⟨50, 50, 50, 51, 51, 52⟩
theorem checkF000P0B0001 : (pF000P0B0001.cert 0 0 0 false 2644) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF000P0B0001

-- N102F000P0B001
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨50, 50, 51, 52, 50, 52⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 2645) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF000P0B001

-- N102F000P0B01
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨25, 25, 25, 26, 26, 27⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 2391) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF000P0B01
