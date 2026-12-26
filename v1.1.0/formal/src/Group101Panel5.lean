import Group101Side

-- N101F012P0D
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨100000000, 100000000, 108040000, 108754000, 108754000, 109195473⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 7735) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P0D

-- N101F012P1
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1 : Panel := ⟨100000000, 108040000, 100000000, 108040000, 108754000, 109195473⟩
theorem checkF012P1 : (pF012P1.cert 1 2 1 false 7748) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P1

-- N101F012P1D
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨100000000, 108040000, 100000000, 108040000, 108754000, 109195473⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 7737) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P1D
