import Group100Side

-- N100F022P0B001
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B001 : Panel := ⟨400000000, 400000000, 435571909, 436043818, 435100000, 436043818⟩
theorem checkF022P0B001 : (pF022P0B001.cert 2 2 0 false 8297) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF022P0B001

-- N100F022P0B01
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B01 : Panel := ⟨200000000, 200000000, 217550000, 218021909, 218021909, 218493818⟩
theorem checkF022P0B01 : (pF022P0B01.cert 2 2 0 false 8048) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF022P0B01

-- N100F022P0B1
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B1 : Panel := ⟨200000000, 200000000, 218021909, 218493818, 217550000, 218493818⟩
theorem checkF022P0B1 : (pF022P0B1.cert 2 2 0 false 8048) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF022P0B1
