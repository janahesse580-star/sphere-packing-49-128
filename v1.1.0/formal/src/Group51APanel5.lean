import Group51ASide

-- N51AF011P1D
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨100000, 112399, 100000, 112399, 112399, 113482⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 3913) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF011P1D

-- N51AF012P0
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0 : Panel := ⟨100000000, 100000000, 112399000, 113482000, 113482000, 114251543⟩
theorem checkF012P0 : (pF012P0.cert 1 2 0 false 5684) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF012P0

-- N51AF012P0D
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨100000000, 100000000, 112399000, 113482000, 113482000, 114251543⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 5677) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF012P0D
