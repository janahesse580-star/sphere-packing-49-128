import Group97Side

-- N97F022P0B01
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B01 : Panel := ⟨40000000, 40000000, 43582800, 43679159, 43679159, 43775518⟩
theorem checkF022P0B01 : (pF022P0B01.cert 2 2 0 false 7422) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF022P0B01

-- N97F022P0B1
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B1 : Panel := ⟨40000000, 40000000, 43679159, 43775518, 43582800, 43775518⟩
theorem checkF022P0B1 : (pF022P0B1.cert 2 2 0 false 7422) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF022P0B1

-- N97F022P0D
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨20000000, 20000000, 21791400, 21887759, 21791400, 21887759⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 7163) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF022P0D
