import Group103Side

-- N103F012P0D
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P0D : Panel := ⟨25000000, 25000000, 26985000, 27159250, 27159250, 27275323⟩
theorem checkF012P0D : (pF012P0D.cert 1 2 0 true 7481) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF012P0D

-- N103F012P1
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1 : Panel := ⟨25000000, 26985000, 25000000, 26985000, 27159250, 27275323⟩
theorem checkF012P1 : (pF012P1.cert 1 2 1 false 7494) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF012P1

-- N103F012P1D
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF012P1D : Panel := ⟨25000000, 26985000, 25000000, 26985000, 27159250, 27275323⟩
theorem checkF012P1D : (pF012P1D.cert 1 2 1 true 7483) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF012P1D
