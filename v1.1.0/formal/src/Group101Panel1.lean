import Group101Side

-- N101F000P0B001
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨10000, 10000, 10201, 10402, 10000, 10402⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 4409) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF000P0B001

-- N101F000P0B01
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨5000, 5000, 5000, 5201, 5201, 5402⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 4162) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF000P0B01

-- N101F000P0B1
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨5000, 5000, 5201, 5402, 5000, 5402⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 4163) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF000P0B1
