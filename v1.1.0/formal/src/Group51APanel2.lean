import Group51ASide

-- N51AF000P0B1
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B1 : Panel := ⟨200000, 200000, 212399, 224798, 200000, 224798⟩
theorem checkF000P0B1 : (pF000P0B1.cert 0 0 0 false 4078) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF000P0B1

-- N51AF001P0
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P0 : Panel := ⟨100000, 100000, 100000, 112399, 112399, 113482⟩
theorem checkF001P0 : (pF001P0.cert 0 1 0 false 3906) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF001P0

-- N51AF001P2
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨100000, 112399, 100000, 112399, 100000, 112399⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 3909) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF001P2
