import Group98Side

-- N98F000P0B00000
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00000 : Panel := ⟨4000, 4000, 4000, 4041, 4000, 4082⟩
theorem checkF000P0B00000 : (pF000P0B00000.cert 0 0 0 false 4133) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF000P0B00000

-- N98F000P0B00001
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00001 : Panel := ⟨4000, 4000, 4041, 4082, 4000, 4082⟩
theorem checkF000P0B00001 : (pF000P0B00001.cert 0 0 0 false 4133) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF000P0B00001

-- N98F000P0B0001
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0001 : Panel := ⟨2000, 2000, 2000, 2041, 2041, 2082⟩
theorem checkF000P0B0001 : (pF000P0B0001.cert 0 0 0 false 3886) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF000P0B0001
