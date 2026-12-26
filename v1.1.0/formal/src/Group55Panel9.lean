import Group55Side

-- N55F022P1B0
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1B0 : Panel := ⟨5000000, 5637650, 5000000, 5294450, 5637650, 5676889⟩
theorem checkF022P1B0 : (pF022P1B0.cert 2 2 1 false 5123) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF022P1B0

-- N55F022P1B100
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1B100 : Panel := ⟨10000000, 11275300, 10588900, 10883350, 11275300, 11314539⟩
theorem checkF022P1B100 : (pF022P1B100.cert 2 2 1 false 5311) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF022P1B100

-- N55F022P1B101
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1B101 : Panel := ⟨10000000, 11275300, 10883350, 11177800, 11275300, 11314539⟩
theorem checkF022P1B101 : (pF022P1B101.cert 2 2 1 false 5313) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF022P1B101
