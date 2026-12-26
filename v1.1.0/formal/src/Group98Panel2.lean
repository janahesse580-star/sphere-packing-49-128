import Group98Side

-- N98F001P0
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨100000, 100000, 100000, 108200, 108200, 108907⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 5302) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF001P0

-- N98F001P2
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨500, 541, 500, 541, 500, 541⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 3401) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF001P2

-- N98F002P0
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨100000000, 100000000, 100000000, 108200000, 108907000, 109385747⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 7784) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF002P0
