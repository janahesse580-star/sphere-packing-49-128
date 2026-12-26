import Group100Side

-- N100F002P2
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨20000, 21755, 20000, 21616, 20000, 21616⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 4726) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF002P2

-- N100F011P0
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0 : Panel := ⟨20000, 20000, 21616, 21755, 21616, 21755⟩
theorem checkF011P0 : (pF011P0.cert 1 1 0 false 4735) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF011P0

-- N100F011P0D
namespace Shells.Example100
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨20000, 20000, 21616, 21755, 21616, 21755⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 4726) = true := by
  decide +kernel
end Shells.Example100
#print axioms Shells.Example100.checkF011P0D
