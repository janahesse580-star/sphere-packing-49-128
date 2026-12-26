import Group101Side

-- N101F022P0D
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨100000000, 100000000, 108754000, 109195473, 108754000, 109195473⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 7736) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF022P0D

-- N101F022P1
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1 : Panel := ⟨100000000, 108754000, 100000000, 108040000, 108754000, 109195473⟩
theorem checkF022P1 : (pF022P1.cert 2 2 1 false 7750) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF022P1

-- N101F022P1D
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨100000000, 108754000, 100000000, 108040000, 108754000, 109195473⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 7738) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF022P1D
