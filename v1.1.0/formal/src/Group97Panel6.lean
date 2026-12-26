import Group97Side

-- N97F012P1D
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨20000000, 21646000, 20000000, 21646000, 21791400, 21887759⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 7164) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF012P1D

-- N97F012P2
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2 : Panel := ⟨100000, 108957, 100000, 108230, 108230, 108957⟩
theorem checkF012P2 : (pF012P2.cert 1 2 2 false 5271) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF012P2

-- N97F012P2D
namespace Shells.Example97
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨100000, 108957, 100000, 108230, 108230, 108957⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 5260) = true := by
  decide +kernel
end Shells.Example97
#print axioms Shells.Example97.checkF012P2D
