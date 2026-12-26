import N119Stitch
import N119F011P0B00
import N119F011P0B01
import N119F011P0B1
import N119F011P0D
import N119F011P1
import N119F011P1D
namespace Shells.Example119
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF011P0B00 : Box 1 1 0 false 1 firstCut (107549/100000) firstCut (107549/100000) := by
  apply Box.of_panel checkF011P0B00 (by decide +kernel)
  norm_num [Panel.fraction,pF011P0B00,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF011P0B01 : Box 1 1 0 false 1 firstCut (107549/100000) (107549/100000) secondCut := by
  apply Box.of_panel checkF011P0B01 (by decide +kernel)
  norm_num [Panel.fraction,pF011P0B01,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF011P0B0 : Box 1 1 0 false 1 firstCut (107549/100000) firstCut secondCut :=
  Box.cutY boxF011P0B00 boxF011P0B01

theorem boxF011P0B1 : Box 1 1 0 false 1 (107549/100000) secondCut firstCut secondCut := by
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
end Shells.Example119
#print axioms Shells.Example119.boxF011P0
