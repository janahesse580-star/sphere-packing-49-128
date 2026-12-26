import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨10000000, 10724000, 10000000, 10724000, 10785800, 10828037⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 7751) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF012P1D
