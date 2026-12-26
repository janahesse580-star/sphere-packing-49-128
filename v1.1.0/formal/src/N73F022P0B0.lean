import N73FaceCode
namespace Shells.Example73
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B0 : Panel := ⟨200000000, 200000000, 221640000, 222185161, 221640000, 222730322⟩
theorem checkF022P0B0 : (pF022P0B0.cert 2 2 0 false 7124) = true := by
  decide +kernel
end Shells.Example73
#print axioms Shells.Example73.checkF022P0B0
