import Group98Side

-- N98F012P1D
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨100000000, 108200000, 100000000, 108200000, 108907000, 109385747⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 7791) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF012P1D

-- N98F012P2
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2 : Panel := ⟨100000, 108907, 100000, 108200, 108200, 108907⟩
theorem checkF012P2 : (pF012P2.cert 1 2 2 false 5321) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF012P2

-- N98F012P2D
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨100000, 108907, 100000, 108200, 108200, 108907⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 5310) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF012P2D
