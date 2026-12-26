import Group103Side

-- N103F022P0D
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0D : Panel := ⟨25000000, 25000000, 27159250, 27275323, 27159250, 27275323⟩
theorem checkF022P0D : (pF022P0D.cert 2 2 0 true 7482) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF022P0D

-- N103F022P1
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1 : Panel := ⟨25000000, 27159250, 25000000, 26985000, 27159250, 27275323⟩
theorem checkF022P1 : (pF022P1.cert 2 2 1 false 7496) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF022P1

-- N103F022P1D
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P1D : Panel := ⟨25000000, 27159250, 25000000, 26985000, 27159250, 27275323⟩
theorem checkF022P1D : (pF022P1D.cert 2 2 1 true 7484) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF022P1D
