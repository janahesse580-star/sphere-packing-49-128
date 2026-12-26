import N119Stitch
import N119F000P0B00000
import N119F000P0B00001
import N119F000P0B0001
import N119F000P0B001
import N119F000P0B01
import N119F000P0B1
namespace Shells.Example119
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF000P0B00000 : Box 0 0 0 false 1 1 (20181/20000) 1 (10181/10000) := by
  apply Box.of_panel checkF000P0B00000 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B00000,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B00001 : Box 0 0 0 false 1 (20181/20000) (10181/10000) 1 (10181/10000) := by
  apply Box.of_panel checkF000P0B00001 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B00001,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B0000 : Box 0 0 0 false 1 1 (10181/10000) 1 (10181/10000) :=
  Box.cutX boxF000P0B00000 boxF000P0B00001

theorem boxF000P0B0001 : Box 0 0 0 false 1 1 (10181/10000) (10181/10000) (5181/5000) := by
  apply Box.of_panel checkF000P0B0001 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B0001,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B000 : Box 0 0 0 false 1 1 (10181/10000) 1 (5181/5000) :=
  Box.cutY boxF000P0B0000 boxF000P0B0001

theorem boxF000P0B001 : Box 0 0 0 false 1 (10181/10000) (5181/5000) 1 (5181/5000) := by
  apply Box.of_panel checkF000P0B001 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B001,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B00 : Box 0 0 0 false 1 1 (5181/5000) 1 (5181/5000) :=
  Box.cutX boxF000P0B000 boxF000P0B001

theorem boxF000P0B01 : Box 0 0 0 false 1 1 (5181/5000) (5181/5000) firstCut := by
  apply Box.of_panel checkF000P0B01 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B01,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0B0 : Box 0 0 0 false 1 1 (5181/5000) 1 firstCut :=
  Box.cutY boxF000P0B00 boxF000P0B01

theorem boxF000P0B1 : Box 0 0 0 false 1 (5181/5000) firstCut 1 firstCut := by
  apply Box.of_panel checkF000P0B1 (by decide +kernel)
  norm_num [Panel.fraction,pF000P0B1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF000P0 : Box 0 0 0 false 1 1 firstCut 1 firstCut :=
  Box.cutX boxF000P0B0 boxF000P0B1

end
end Shells.Example119
#print axioms Shells.Example119.boxF000P0
