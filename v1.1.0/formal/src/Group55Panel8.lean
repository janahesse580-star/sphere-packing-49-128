import Group55Side

-- N55F012P2D
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨100000, 112753, 100000, 111778, 111778, 112753⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 4069) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P2D

-- N55F022P0
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0 : Panel := ⟨5000000, 5000000, 5637650, 5676889, 5637650, 5676889⟩
theorem checkF022P0 : (pF022P0.cert 2 2 0 false 5121) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF022P0

-- N55F022P0D
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨5000000, 5000000, 5637650, 5676889, 5637650, 5676889⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 5112) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF022P0D
