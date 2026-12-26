import Group98Side

-- N98F022P1D
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨100000000, 108907000, 100000000, 108200000, 108907000, 109385747⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 7792) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF022P1D
