import Group103Side

-- N103F000P0B01
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨10000, 10000, 10000, 10397, 10397, 10794⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 4566) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF000P0B01

-- N103F000P0B1
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨10000, 10000, 10397, 10794, 10000, 10794⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 4567) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF000P0B1

-- N103F001P0
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨100000, 100000, 100000, 107940, 107940, 108637⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 5427) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF001P0
