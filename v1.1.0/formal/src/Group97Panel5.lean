import Group97Side

-- N97F012P0
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0 : Panel := ⟨20000000, 20000000, 21646000, 21791400, 21791400, 21887759⟩
theorem checkF012P0 : (pF012P0.cert 1 2 0 false 7171) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF012P0

-- N97F012P0D
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨20000000, 20000000, 21646000, 21791400, 21791400, 21887759⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 7161) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF012P0D

-- N97F012P1
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1 : Panel := ⟨20000000, 21646000, 20000000, 21646000, 21791400, 21887759⟩
theorem checkF012P1 : (pF012P1.cert 1 2 1 false 7175) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF012P1
