import Group97Side

-- N97F011P0D
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨100000, 100000, 108230, 108957, 108230, 108957⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 5257) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF011P0D

-- N97F011P1
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨100000, 108230, 100000, 108230, 108230, 108957⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 5269) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF011P1

-- N97F011P1D
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨100000, 108230, 100000, 108230, 108230, 108957⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 5259) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF011P1D
