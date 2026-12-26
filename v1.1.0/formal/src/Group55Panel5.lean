import Group55Side

-- N55F012P0D
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨5000000, 5000000, 5588900, 5637650, 5637650, 5676889⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 5110) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P0D

-- N55F012P1B0
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1B0 : Panel := ⟨5000000, 5588900, 5000000, 5294450, 5637650, 5676889⟩
theorem checkF012P1B0 : (pF012P1B0.cert 1 2 1 false 5120) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P1B0

-- N55F012P1B1
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1B1 : Panel := ⟨5000000, 5588900, 5294450, 5588900, 5637650, 5676889⟩
theorem checkF012P1B1 : (pF012P1B1.cert 1 2 1 false 5124) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P1B1
