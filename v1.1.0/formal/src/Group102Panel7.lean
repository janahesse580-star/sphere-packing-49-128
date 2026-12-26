import Group102Side

-- N102F012P2
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2 : Panel := ⟨20000, 21737, 20000, 21600, 21600, 21737⟩
theorem checkF012P2 : (pF012P2.cert 1 2 2 false 4897) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF012P2

-- N102F012P2D
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨20000, 21737, 20000, 21600, 21600, 21737⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 4886) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF012P2D

-- N102F022P0B000
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B000 : Panel := ⟨50000000, 50000000, 54342500, 54400803, 54342500, 54459106⟩
theorem checkF022P0B000 : (pF022P0B000.cert 2 2 0 false 7796) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF022P0B000
