import Group51ASide

-- N51AF011P0B1
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B1 : Panel := ⟨200000, 200000, 225881, 226964, 224798, 226964⟩
theorem checkF011P0B1 : (pF011P0B1.cert 1 1 0 false 4095) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF011P0B1

-- N51AF011P0D
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨100000, 100000, 112399, 113482, 112399, 113482⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 3911) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF011P0D

-- N51AF011P1
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨100000, 112399, 100000, 112399, 112399, 113482⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 3922) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF011P1
