import Group55Side

-- N55F011P1
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨100000, 111778, 100000, 111778, 111778, 112753⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 4075) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF011P1

-- N55F011P1D
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨100000, 111778, 100000, 111778, 111778, 112753⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 4066) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF011P1D

-- N55F012P0
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0 : Panel := ⟨5000000, 5000000, 5588900, 5637650, 5637650, 5676889⟩
theorem checkF012P0 : (pF012P0.cert 1 2 0 false 5118) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P0
