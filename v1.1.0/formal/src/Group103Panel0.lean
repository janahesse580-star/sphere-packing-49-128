import Group103Side

-- N103F000P0B0000
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0000 : Panel := ⟨20000, 20000, 20000, 20397, 20000, 20397⟩
theorem checkF000P0B0000 : (pF000P0B0000.cert 0 0 0 false 4818) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF000P0B0000

-- N103F000P0B0001
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0001 : Panel := ⟨20000, 20000, 20000, 20397, 20397, 20794⟩
theorem checkF000P0B0001 : (pF000P0B0001.cert 0 0 0 false 4819) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF000P0B0001

-- N103F000P0B001
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨20000, 20000, 20397, 20794, 20000, 20794⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 4820) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF000P0B001
