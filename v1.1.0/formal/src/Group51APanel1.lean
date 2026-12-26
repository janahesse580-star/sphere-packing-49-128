import Group51ASide

-- N51AF000P0B0001
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0001 : Panel := ⟨400000, 400000, 400000, 412399, 412399, 424798⟩
theorem checkF000P0B0001 : (pF000P0B0001.cert 0 0 0 false 4250) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF000P0B0001

-- N51AF000P0B001
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨400000, 400000, 412399, 424798, 400000, 424798⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 4251) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF000P0B001

-- N51AF000P0B01
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨200000, 200000, 200000, 212399, 212399, 224798⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 4076) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF000P0B01
