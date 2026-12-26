import Group51ASide

-- N51AF000P0B000000
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B000000 : Panel := ⟨800000, 800000, 800000, 812399, 800000, 812399⟩
theorem checkF000P0B000000 : (pF000P0B000000.cert 0 0 0 false 4424) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF000P0B000000

-- N51AF000P0B000001
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B000001 : Panel := ⟨800000, 800000, 800000, 812399, 812399, 824798⟩
theorem checkF000P0B000001 : (pF000P0B000001.cert 0 0 0 false 4425) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF000P0B000001

-- N51AF000P0B00001
namespace Shells.Example51A
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF000P0B00001 : Panel := ⟨800000, 800000, 812399, 824798, 800000, 824798⟩
theorem checkF000P0B00001 : (pF000P0B00001.cert 0 0 0 false 4426) = true := by
  decide +kernel
end Shells.Example51A
#print axioms Shells.Example51A.checkF000P0B00001
