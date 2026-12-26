import Group103Side

-- N103F022P0B001
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B001 : Panel := ⟨100000000, 100000000, 108753073, 108869146, 108637000, 108869146⟩
theorem checkF022P0B001 : (pF022P0B001.cert 2 2 0 false 8006) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF022P0B001

-- N103F022P0B01
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B01 : Panel := ⟨50000000, 50000000, 54318500, 54434573, 54434573, 54550646⟩
theorem checkF022P0B01 : (pF022P0B01.cert 2 2 0 false 7749) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF022P0B01

-- N103F022P0B1
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B1 : Panel := ⟨50000000, 50000000, 54434573, 54550646, 54318500, 54550646⟩
theorem checkF022P0B1 : (pF022P0B1.cert 2 2 0 false 7749) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF022P0B1
