import N73Stitch
import N73F022P0B0
import N73F022P0B1
import N73F022P0D
import N73F022P1
import N73F022P1D
namespace Shells.Example73
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF022P0B0 : Box 2 2 0 false 1 secondCut (222185161/200000000) secondCut edge := by
  apply Box.of_panel checkF022P0B0 (by decide +kernel)
  norm_num [Panel.fraction,pF022P0B0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF022P0B1 : Box 2 2 0 false 1 (222185161/200000000) edge secondCut edge := by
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
end Shells.Example73
#print axioms Shells.Example73.boxF022P0
