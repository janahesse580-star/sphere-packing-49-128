import Group51ASide

-- N51AF012P1
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1 : Panel := ⟨100000000, 112399000, 100000000, 112399000, 113482000, 114251543⟩
theorem checkF012P1 : (pF012P1.cert 1 2 1 false 5688) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF012P1

-- N51AF012P1D
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨100000000, 112399000, 100000000, 112399000, 113482000, 114251543⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 5679) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF012P1D

-- N51AF012P2
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2 : Panel := ⟨100000, 113482, 100000, 112399, 112399, 113482⟩
theorem checkF012P2 : (pF012P2.cert 1 2 2 false 3924) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF012P2
