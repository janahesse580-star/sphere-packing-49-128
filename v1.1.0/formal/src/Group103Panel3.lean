import Group103Side

-- N103F011P0B0
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B0 : Panel := ⟨200000, 200000, 215880, 216577, 215880, 217274⟩
theorem checkF011P0B0 : (pF011P0B0.cert 1 1 0 false 5698) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF011P0B0

-- N103F011P0B1
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0B1 : Panel := ⟨200000, 200000, 216577, 217274, 215880, 217274⟩
theorem checkF011P0B1 : (pF011P0B1.cert 1 1 0 false 5698) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF011P0B1

-- N103F011P0D
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P0D : Panel := ⟨100000, 100000, 107940, 108637, 107940, 108637⟩
theorem checkF011P0D : (pF011P0D.cert 1 1 0 true 5432) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF011P0D
