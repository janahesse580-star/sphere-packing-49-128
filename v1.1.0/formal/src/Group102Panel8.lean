import Group102Side

-- N102F022P0B0010
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B0010 : Panel := ⟨50000000, 50000000, 54400803, 54459106, 54342500, 54400803⟩
theorem checkF022P0B0010 : (pF022P0B0010.cert 2 2 0 false 7796) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF022P0B0010

-- N102F022P0B0011
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B0011 : Panel := ⟨50000000, 50000000, 54400803, 54459106, 54400803, 54459106⟩
theorem checkF022P0B0011 : (pF022P0B0011.cert 2 2 0 false 7796) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF022P0B0011

-- N102F022P0B01
namespace Shells.Example102
open PackingBase Grid PackingM Set
set_option autoImplicit false
set_option maxHeartbeats 180000000
set_option maxRecDepth 30000
def pF022P0B01 : Panel := ⟨25000000, 25000000, 27171250, 27229553, 27229553, 27287856⟩
theorem checkF022P0B01 : (pF022P0B01.cert 2 2 0 false 7539) = true := by
  decide +kernel
end Shells.Example102
#print axioms Shells.Example102.checkF022P0B01
