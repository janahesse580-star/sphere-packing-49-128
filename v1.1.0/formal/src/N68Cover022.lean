import N68Stitch
import N68F022P0
import N68F022P0D
import N68F022P1
import N68F022P1D
namespace Shells.Example68
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF022P0 : Box 2 2 0 false 1 secondCut edge secondCut edge := by
  apply Box.of_panel checkF022P0 (by decide +kernel)
  norm_num [Panel.fraction,pF022P0,firstCut,secondCut,edge,radiusNum,radiusDen]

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
end Shells.Example68
#print axioms Shells.Example68.boxF022P0
