import Group55Side

-- N55F001P0
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨100000, 100000, 100000, 111778, 111778, 112753⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 4059) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF001P0

-- N55F001P2
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨50000, 55889, 50000, 55889, 50000, 55889⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 3877) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF001P2

-- N55F002P0
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨5000000, 5000000, 5000000, 5588900, 5637650, 5676889⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 5106) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF002P0
