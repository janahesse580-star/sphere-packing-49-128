import Group101Side

-- N101F000P0B00000
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00000 : Panel := ⟨20000, 20000, 20000, 20201, 20000, 20402⟩
theorem checkF000P0B00000 : (pF000P0B00000.cert 0 0 0 false 4655) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF000P0B00000

-- N101F000P0B00001
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00001 : Panel := ⟨20000, 20000, 20201, 20402, 20000, 20402⟩
theorem checkF000P0B00001 : (pF000P0B00001.cert 0 0 0 false 4656) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF000P0B00001

-- N101F000P0B0001
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0001 : Panel := ⟨10000, 10000, 10000, 10201, 10201, 10402⟩
theorem checkF000P0B0001 : (pF000P0B0001.cert 0 0 0 false 4408) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF000P0B0001
