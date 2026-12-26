import Group101Side

-- N101F012P2B11111
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2B11111 : Panel := ⟨200000, 217508, 214070, 216080, 217151, 217508⟩
theorem checkF012P2B11111 : (pF012P2B11111.cert 1 2 2 false 5519) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P2B11111

-- N101F012P2D
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨50000, 54377, 50000, 54020, 54020, 54377⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 5007) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF012P2D

-- N101F022P0
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0 : Panel := ⟨100000000, 100000000, 108754000, 109195473, 108754000, 109195473⟩
theorem checkF022P0 : (pF022P0.cert 2 2 0 false 7746) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF022P0
