import Group51BSide

-- N51BF011P0B0
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B0 : Panel := ⟨100000, 100000, 112399, 112912, 112399, 113425⟩
theorem checkF011P0B0 : (pF011P0B0.cert 1 1 0 false 3926) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF011P0B0

-- N51BF011P0B1
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B1 : Panel := ⟨100000, 100000, 112912, 113425, 112399, 113425⟩
theorem checkF011P0B1 : (pF011P0B1.cert 1 1 0 false 3926) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF011P0B1

-- N51BF011P0D
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨100000, 100000, 112399, 113425, 112399, 113425⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 3919) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF011P0D
