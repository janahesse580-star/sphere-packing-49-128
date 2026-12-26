import Group103Side

-- N103F001P2
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF001P2 : Panel := ⟨5000, 5397, 5000, 5397, 5000, 5397⟩
theorem checkF001P2 : (pF001P2.cert 0 1 2 false 4319) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF001P2

-- N103F002P0
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P0 : Panel := ⟨25000000, 25000000, 25000000, 26985000, 27159250, 27275323⟩
theorem checkF002P0 : (pF002P0.cert 0 2 0 false 7476) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF002P0

-- N103F002P2
namespace Shells.Example103
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF002P2 : Panel := ⟨100000, 108637, 100000, 107940, 100000, 107940⟩
theorem checkF002P2 : (pF002P2.cert 0 2 2 false 5432) = true := by
  decide +kernel
end Shells.Example103
#print axioms Shells.Example103.checkF002P2
