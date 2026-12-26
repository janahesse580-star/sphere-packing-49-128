import Stitch
import F000P0B0000
import F000P0B0001
import F000P0B001
import F000P0B01
import F000P0B1
namespace Shells.Example72
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF000P0B0000 : Box 0 0 0 false 1 1 (12811/12500) 1 (12811/12500) := by
  apply Box.of_panel checkF000P0B0000 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B0000,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B0001 : Box 0 0 0 false 1 1 (12811/12500) (12811/12500) (6561/6250) := by
  apply Box.of_panel checkF000P0B0001 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B0001,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B000 : Box 0 0 0 false 1 1 (12811/12500) 1 (6561/6250) :=
  Box.cutY boxF000P0B0000 boxF000P0B0001

theorem boxF000P0B001 : Box 0 0 0 false 1 (12811/12500) (6561/6250) 1 (6561/6250) := by
  apply Box.of_panel checkF000P0B001 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B001,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B00 : Box 0 0 0 false 1 1 (6561/6250) 1 (6561/6250) :=
  Box.cutX boxF000P0B000 boxF000P0B001

theorem boxF000P0B01 : Box 0 0 0 false 1 1 (6561/6250) (6561/6250) firstCut := by
  apply Box.of_panel checkF000P0B01 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B01,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B0 : Box 0 0 0 false 1 1 (6561/6250) 1 firstCut :=
  Box.cutY boxF000P0B00 boxF000P0B01

theorem boxF000P0B1 : Box 0 0 0 false 1 (6561/6250) firstCut 1 firstCut := by
  apply Box.of_panel checkF000P0B1 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0 : Box 0 0 0 false 1 1 firstCut 1 firstCut :=
  Box.cutX boxF000P0B0 boxF000P0B1

end
end Shells.Example72
#print axioms Shells.Example72.boxF000P0
