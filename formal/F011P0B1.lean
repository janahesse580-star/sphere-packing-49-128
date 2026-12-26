import FaceCode
namespace Shells.Example72
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 30000
def pF011P0B1 : Panel := ⟨200000, 200000, 220867, 221830, 219904, 221830⟩
theorem checkF011P0B1 : (pF011P0B1.cert 1 1 0 false 4822) = true := by
  decide +kernel
end Shells.Example72
#print axioms Shells.Example72.checkF011P0B1
