import Stitch
import F011P0B0
import F011P0B1
import F011P0D
import F011P1
import F011P1D
namespace Shells.Example72
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF011P0B0 : Box 1 1 0 false 1 firstCut (220867/200000) firstCut secondCut := by
  apply Box.of_panel checkF011P0B0 (by decide +kernel)
  norm_num [Panel.fraction,pF011P0B0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF011P0B1 : Box 1 1 0 false 1 (220867/200000) secondCut firstCut secondCut := by
  apply Box.of_panel checkF011P0B1 (by decide +kernel)
  norm_num [Panel.fraction,pF011P0B1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF011P0 : Box 1 1 0 false 1 firstCut secondCut firstCut secondCut :=
  Box.cutX boxF011P0B0 boxF011P0B1

theorem boxF011P0D : Box 1 1 0 true 1 firstCut secondCut firstCut secondCut := by
  apply Box.of_panel checkF011P0D (by decide +kernel)
  norm_num [Panel.fraction,pF011P0D,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF011P1 : Box 1 1 1 false firstCut 1 firstCut firstCut secondCut := by
  apply Box.of_panel checkF011P1 (by decide +kernel)
  norm_num [Panel.fraction,pF011P1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF011P1D : Box 1 1 1 true firstCut 1 firstCut firstCut secondCut := by
  apply Box.of_panel checkF011P1D (by decide +kernel)
  norm_num [Panel.fraction,pF011P1D,firstCut,secondCut,edge,radiusNum,radiusDen]

end
end Shells.Example72
#print axioms Shells.Example72.boxF011P0
