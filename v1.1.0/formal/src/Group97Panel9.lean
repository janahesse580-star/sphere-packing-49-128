import Group97Side

-- N97F022P1
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1 : Panel := ⟨20000000, 21791400, 20000000, 21646000, 21791400, 21887759⟩
theorem checkF022P1 : (pF022P1.cert 2 2 1 false 7177) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF022P1

-- N97F022P1D
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨20000000, 21791400, 20000000, 21646000, 21791400, 21887759⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 7165) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF022P1D
