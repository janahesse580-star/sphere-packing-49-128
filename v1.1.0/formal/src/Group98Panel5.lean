import Group98Side

-- N98F012P0
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0 : Panel := ⟨100000000, 100000000, 108200000, 108907000, 108907000, 109385747⟩
theorem checkF012P0 : (pF012P0.cert 1 2 0 false 7799) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF012P0

-- N98F012P0D
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨100000000, 100000000, 108200000, 108907000, 108907000, 109385747⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 7789) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF012P0D

-- N98F012P1
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1 : Panel := ⟨100000000, 108200000, 100000000, 108200000, 108907000, 109385747⟩
theorem checkF012P1 : (pF012P1.cert 1 2 1 false 7803) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF012P1
