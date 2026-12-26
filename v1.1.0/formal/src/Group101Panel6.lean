import Group101Side

-- N101F012P2B0
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B0 : Panel := ⟨50000, 54377, 50000, 52010, 54020, 54377⟩
theorem checkF012P2B0 : (pF012P2B0.cert 1 2 2 false 5016) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P2B0

-- N101F012P2B10
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B10 : Panel := ⟨100000, 108754, 104020, 108040, 108040, 108397⟩
theorem checkF012P2B10 : (pF012P2B10.cert 1 2 2 false 5269) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P2B10

-- N101F012P2B110
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B110 : Panel := ⟨100000, 108754, 104020, 106030, 108397, 108754⟩
theorem checkF012P2B110 : (pF012P2B110.cert 1 2 2 false 5268) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P2B110
