import N68FaceCode
namespace Shells.Example68
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0000 : Panel := ⟨200000, 200000, 200000, 205149, 200000, 205149⟩
theorem checkF000P0B0000 : (pF000P0B0000.cert 0 0 0 false 4611) = true := by
  decide +kernel
end Shells.Example68
#print axioms Shells.Example68.checkF000P0B0000
