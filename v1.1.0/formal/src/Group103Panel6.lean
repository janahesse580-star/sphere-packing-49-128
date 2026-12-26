import Group103Side

-- N103F012P2
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2 : Panel := ⟨100000, 108637, 100000, 107940, 107940, 108637⟩
theorem checkF012P2 : (pF012P2.cert 1 2 2 false 5447) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF012P2

-- N103F012P2D
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P2D : Panel := ⟨100000, 108637, 100000, 107940, 107940, 108637⟩
theorem checkF012P2D : (pF012P2D.cert 1 2 2 true 5436) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF012P2D

-- N103F022P0B000
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B000 : Panel := ⟨100000000, 100000000, 108637000, 108753073, 108637000, 108869146⟩
theorem checkF022P0B000 : (pF022P0B000.cert 2 2 0 false 8006) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF022P0B000
