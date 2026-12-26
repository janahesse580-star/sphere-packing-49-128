import Group101Side

-- N101F002P2
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨50000, 54377, 50000, 54020, 50000, 54020⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 5003) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF002P2

-- N101F011P0
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0 : Panel := ⟨50000, 50000, 54020, 54377, 54020, 54377⟩
theorem checkF011P0 : (pF011P0.cert 1 1 0 false 5012) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF011P0

-- N101F011P0D
namespace Shells.Example101
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨50000, 50000, 54020, 54377, 54020, 54377⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 5003) = true := by
  decide +kernel
end Shells.Example101
#print axioms Shells.Example101.checkF011P0D
