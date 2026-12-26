import Group55Side

-- N55F002P2
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨100000, 112753, 100000, 111778, 100000, 111778⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 4065) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF002P2

-- N55F011P0
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0 : Panel := ⟨100000, 100000, 111778, 112753, 111778, 112753⟩
theorem checkF011P0 : (pF011P0.cert 1 1 0 false 4071) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF011P0

-- N55F011P0D
namespace Shells.Example55
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨100000, 100000, 111778, 112753, 111778, 112753⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 4064) = true := by
  decide +kernel
end Shells.Example55
#print axioms Shells.Example55.checkF011P0D
