import Group101Side

-- N101F001P0
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨50000, 50000, 50000, 54020, 54020, 54377⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 4998) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF001P0

-- N101F001P2
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨2500, 2701, 2500, 2701, 2500, 2701⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 3925) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF001P2

-- N101F002P0
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨100000000, 100000000, 100000000, 108040000, 108754000, 109195473⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 7730) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF002P0
