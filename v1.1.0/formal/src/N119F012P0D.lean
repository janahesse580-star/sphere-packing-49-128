import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨10000000, 10000000, 10724000, 10785800, 10785800, 10828037⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 7749) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF012P0D
