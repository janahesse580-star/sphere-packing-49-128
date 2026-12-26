import N119FaceCode
namespace Shells.Example119
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B0 : Panel := ⟨20000000, 20000000, 21571600, 21613837, 21571600, 21656074⟩
theorem checkF022P0B0 : (pF022P0B0.cert 2 2 0 false 8042) = true := by
  decide +kernel
end Shells.Example119
#print axioms Shells.Example119.checkF022P0B0
