import Group103Side

-- N103F011P1
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1 : Panel := ⟨100000, 107940, 100000, 107940, 107940, 108637⟩
theorem checkF011P1 : (pF011P1.cert 1 1 1 false 5445) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF011P1

-- N103F011P1D
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF011P1D : Panel := ⟨100000, 107940, 100000, 107940, 107940, 108637⟩
theorem checkF011P1D : (pF011P1D.cert 1 1 1 true 5434) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF011P1D

-- N103F012P0
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0 : Panel := ⟨25000000, 25000000, 26985000, 27159250, 27159250, 27275323⟩
theorem checkF012P0 : (pF012P0.cert 1 2 0 false 7490) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF012P0
