import Group100Side

-- N100F022P0D
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨100000000, 100000000, 108775000, 109246909, 108775000, 109246909⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 7788) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF022P0D

-- N100F022P1
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1 : Panel := ⟨100000000, 108775000, 100000000, 108080000, 108775000, 109246909⟩
theorem checkF022P1 : (pF022P1.cert 2 2 1 false 7803) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF022P1

-- N100F022P1D
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨100000000, 108775000, 100000000, 108080000, 108775000, 109246909⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 7791) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF022P1D
