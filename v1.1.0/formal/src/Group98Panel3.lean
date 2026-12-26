import Group98Side

-- N98F002P2
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨100000, 108907, 100000, 108200, 100000, 108200⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 5306) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF002P2

-- N98F011P0B0
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B0 : Panel := ⟨200000, 200000, 216400, 217107, 216400, 217814⟩
theorem checkF011P0B0 : (pF011P0B0.cert 1 1 0 false 5565) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF011P0B0

-- N98F011P0B1
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B1 : Panel := ⟨200000, 200000, 217107, 217814, 216400, 217814⟩
theorem checkF011P0B1 : (pF011P0B1.cert 1 1 0 false 5565) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF011P0B1
