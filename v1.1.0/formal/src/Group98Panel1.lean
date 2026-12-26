import Group98Side

-- N98F000P0B001
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨2000, 2000, 2041, 2082, 2000, 2082⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 3886) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF000P0B001

-- N98F000P0B01
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨1000, 1000, 1000, 1041, 1041, 1082⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 3640) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF000P0B01

-- N98F000P0B1
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨1000, 1000, 1041, 1082, 1000, 1082⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 3641) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF000P0B1
