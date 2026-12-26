import Group51BSide

-- N51BF000P0B01
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B01 : Panel := ⟨200000, 200000, 200000, 212399, 212399, 224798⟩
theorem checkF000P0B01 : (pF000P0B01.cert 0 0 0 false 4084) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF000P0B01

-- N51BF000P0B1
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨200000, 200000, 212399, 224798, 200000, 224798⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 4086) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF000P0B1

-- N51BF001P0
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨100000, 100000, 100000, 112399, 112399, 113425⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 3914) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF001P0
