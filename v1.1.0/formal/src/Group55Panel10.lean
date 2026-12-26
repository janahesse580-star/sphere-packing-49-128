import Group55Side

-- N55F022P1B11
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1B11 : Panel := ⟨10000000, 11275300, 10588900, 11177800, 11314539, 11353778⟩
theorem checkF022P1B11 : (pF022P1B11.cert 2 2 1 false 5312) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF022P1B11

-- N55F022P1D
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨5000000, 5637650, 5000000, 5588900, 5637650, 5676889⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 5114) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF022P1D
