import Group101Side

-- N101F011P1
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨50000, 54020, 50000, 54020, 54020, 54377⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 5016) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF011P1

-- N101F011P1D
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨50000, 54020, 50000, 54020, 54020, 54377⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 5005) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF011P1D

-- N101F012P0
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0 : Panel := ⟨100000000, 100000000, 108040000, 108754000, 108754000, 109195473⟩
theorem checkF012P0 : (pF012P0.cert 1 2 0 false 7744) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P0
