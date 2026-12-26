import Group55Side

-- N55F000P0B001
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨200000, 200000, 205889, 211778, 200000, 211778⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 4235) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF000P0B001

-- N55F000P0B01
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨100000, 100000, 100000, 105889, 105889, 111778⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 4052) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF000P0B01

-- N55F000P0B1
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨100000, 100000, 105889, 111778, 100000, 111778⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 4054) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF000P0B1
