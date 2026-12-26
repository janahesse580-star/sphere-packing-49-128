import Group100Side

-- N100F000P0B001
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨5000, 5000, 5101, 5202, 5000, 5202⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 4212) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF000P0B001

-- N100F000P0B01
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨2500, 2500, 2500, 2601, 2601, 2702⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 3966) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF000P0B01

-- N100F000P0B1
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨2500, 2500, 2601, 2702, 2500, 2702⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 3967) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF000P0B1
