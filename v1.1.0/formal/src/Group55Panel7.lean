import Group55Side

-- N55F012P2B101
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B101 : Panel := ⟨200000, 225506, 217667, 223556, 223556, 224531⟩
theorem checkF012P2B101 : (pF012P2B101.cert 1 2 2 false 4266) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P2B101

-- N55F012P2B110
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B110 : Panel := ⟨200000, 225506, 211778, 217667, 224531, 225506⟩
theorem checkF012P2B110 : (pF012P2B110.cert 1 2 2 false 4264) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P2B110

-- N55F012P2B111
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B111 : Panel := ⟨200000, 225506, 217667, 223556, 224531, 225506⟩
theorem checkF012P2B111 : (pF012P2B111.cert 1 2 2 false 4266) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF012P2B111
