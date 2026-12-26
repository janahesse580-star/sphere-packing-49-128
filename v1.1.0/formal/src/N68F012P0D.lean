import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨4000000, 4000000, 4411920, 4451760, 4451760, 4474543⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 5500) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF012P0D
