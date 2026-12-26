import Group51BSide

-- N51BF000P0B0000
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0000 : Panel := ⟨400000, 400000, 400000, 412399, 400000, 412399⟩
theorem checkF000P0B0000 : (pF000P0B0000.cert 0 0 0 false 4256) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF000P0B0000

-- N51BF000P0B0001
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B0001 : Panel := ⟨400000, 400000, 400000, 412399, 412399, 424798⟩
theorem checkF000P0B0001 : (pF000P0B0001.cert 0 0 0 false 4258) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF000P0B0001

-- N51BF000P0B001
namespace Shells.Example51B
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B001 : Panel := ⟨400000, 400000, 412399, 424798, 400000, 424798⟩
theorem checkF000P0B001 : (pF000P0B001.cert 0 0 0 false 4259) = true := by
  decide +kernel
end Shells.Example51B
#print axioms Shells.Example51B.checkF000P0B001
