import Group101Side

-- N101F012P2B11100
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B11100 : Panel := ⟨200000, 217508, 212060, 214070, 216794, 217151⟩
theorem checkF012P2B11100 : (pF012P2B11100.cert 1 2 2 false 5518) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P2B11100

-- N101F012P2B11101
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B11101 : Panel := ⟨200000, 217508, 214070, 216080, 216794, 217151⟩
theorem checkF012P2B11101 : (pF012P2B11101.cert 1 2 2 false 5519) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P2B11101

-- N101F012P2B11110
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B11110 : Panel := ⟨200000, 217508, 212060, 214070, 217151, 217508⟩
theorem checkF012P2B11110 : (pF012P2B11110.cert 1 2 2 false 5518) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P2B11110
