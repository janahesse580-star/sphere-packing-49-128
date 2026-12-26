import Group55Side

-- N55F012P1D
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨5000000, 5588900, 5000000, 5588900, 5637650, 5676889⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 5113) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P1D

-- N55F012P2B0
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B0 : Panel := ⟨100000, 112753, 100000, 105889, 111778, 112753⟩
theorem checkF012P2B0 : (pF012P2B0.cert 1 2 2 false 4076) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P2B0

-- N55F012P2B100
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B100 : Panel := ⟨200000, 225506, 211778, 217667, 223556, 224531⟩
theorem checkF012P2B100 : (pF012P2B100.cert 1 2 2 false 4264) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P2B100
