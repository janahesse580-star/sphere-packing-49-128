import N119Stitch
import N119F022P0B0
import N119F022P0B1
import N119F022P0D
import N119F022P1
import N119F022P1D
namespace Shells.Example119
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF022P0B0 : Box 2 2 0 false 1 secondCut (21613837/20000000) secondCut edge := by
  apply Box.of_panel checkF022P0B0 (by decide +kernel)
  norm_num [Panel.fraction,pF022P0B0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF022P0B1 : Box 2 2 0 false 1 (21613837/20000000) edge secondCut edge := by
  apply Box.of_panel checkF022P0B1 (by decide +kernel)
  norm_num [Panel.fraction,pF022P0B1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF022P0 : Box 2 2 0 false 1 secondCut edge secondCut edge :=
  Box.cutX boxF022P0B0 boxF022P0B1

theorem boxF022P0D : Box 2 2 0 true 1 secondCut edge secondCut edge := by
  apply Box.of_panel checkF022P0D (by decide +kernel)
  norm_num [Panel.fraction,pF022P0D,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF022P1 : Box 2 2 1 false secondCut 1 firstCut secondCut edge := by
  apply Box.of_panel checkF022P1 (by decide +kernel)
  norm_num [Panel.fraction,pF022P1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF022P1D : Box 2 2 1 true secondCut 1 firstCut secondCut edge := by
  apply Box.of_panel checkF022P1D (by decide +kernel)
  norm_num [Panel.fraction,pF022P1D,firstCut,secondCut,edge,radiusNum,radiusDen]

end
end Shells.Example119
#print axioms Shells.Example119.boxF022P0
