import Group99Side

-- N99F011P0D
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨100000, 100000, 108140, 108839, 108140, 108839⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 5273) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF011P0D

-- N99F011P1
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨100000, 108140, 100000, 108140, 108140, 108839⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 5286) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF011P1

-- N99F011P1D
namespace Shells.Example99
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨100000, 108140, 100000, 108140, 108140, 108839⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 5275) = true := by
  decide +kernel
end Shells.Example99
#print axioms Shells.Example99.checkF011P1D
