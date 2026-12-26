import Group55Side

-- N55F000P0B00000
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00000 : Panel := ⟨400000, 400000, 400000, 405889, 400000, 411778⟩
theorem checkF000P0B00000 : (pF000P0B00000.cert 0 0 0 false 4417) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF000P0B00000

-- N55F000P0B00001
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00001 : Panel := ⟨400000, 400000, 405889, 411778, 400000, 411778⟩
theorem checkF000P0B00001 : (pF000P0B00001.cert 0 0 0 false 4417) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF000P0B00001

-- N55F000P0B0001
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0001 : Panel := ⟨200000, 200000, 200000, 205889, 205889, 211778⟩
theorem checkF000P0B0001 : (pF000P0B0001.cert 0 0 0 false 4234) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF000P0B0001
