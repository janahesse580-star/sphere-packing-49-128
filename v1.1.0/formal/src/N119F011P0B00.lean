import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B00 : Panel := ⟨100000, 100000, 107240, 107549, 107240, 107549⟩
theorem checkF011P0B00 : (pF011P0B00.cert 1 1 0 false 5890) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF011P0B00
