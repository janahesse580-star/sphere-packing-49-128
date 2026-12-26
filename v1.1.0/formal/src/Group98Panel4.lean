import Group98Side

-- N98F011P0D
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨100000, 100000, 108200, 108907, 108200, 108907⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 5307) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF011P0D

-- N98F011P1
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨100000, 108200, 100000, 108200, 108200, 108907⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 5320) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF011P1

-- N98F011P1D
namespace Shells.Example98
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨100000, 108200, 100000, 108200, 108200, 108907⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 5309) = true := by
  decide +kernel
end Shells.Example98
#print axioms Shells.Example98.checkF011P1D
