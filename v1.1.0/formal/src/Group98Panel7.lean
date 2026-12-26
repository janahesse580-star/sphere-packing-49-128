import Group98Side

-- N98F022P0
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0 : Panel := ⟨100000000, 100000000, 108907000, 109385747, 108907000, 109385747⟩
theorem checkF022P0 : (pF022P0.cert 2 2 0 false 7800) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF022P0

-- N98F022P0D
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨100000000, 100000000, 108907000, 109385747, 108907000, 109385747⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 7790) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF022P0D

-- N98F022P1
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1 : Panel := ⟨100000000, 108907000, 100000000, 108200000, 108907000, 109385747⟩
theorem checkF022P1 : (pF022P1.cert 2 2 1 false 7804) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF022P1
