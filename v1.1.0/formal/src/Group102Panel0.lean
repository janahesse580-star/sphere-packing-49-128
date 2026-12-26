import Group102Side

-- N102F000P0B000000
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B000000 : Panel := ⟨100, 100, 100, 101, 100, 101⟩
theorem checkF000P0B000000 : (pF000P0B000000.cert 0 0 0 false 2899) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF000P0B000000

-- N102F000P0B000001
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B000001 : Panel := ⟨100, 100, 100, 101, 101, 102⟩
theorem checkF000P0B000001 : (pF000P0B000001.cert 0 0 0 false 2900) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF000P0B000001

-- N102F000P0B00001
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00001 : Panel := ⟨100, 100, 101, 102, 100, 102⟩
theorem checkF000P0B00001 : (pF000P0B00001.cert 0 0 0 false 2900) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF000P0B00001
