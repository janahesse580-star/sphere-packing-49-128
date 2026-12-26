import Group99Side

-- N99F000P0B001
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨20000, 20000, 20407, 20814, 20000, 20814⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 4680) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF000P0B001

-- N99F000P0B01
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨10000, 10000, 10000, 10407, 10407, 10814⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 4433) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF000P0B01

-- N99F000P0B1
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨10000, 10000, 10407, 10814, 10000, 10814⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 4435) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF000P0B1
