import N73Stitch
import N73F001P0
import N73F001P2
namespace Shells.Example73
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF001P0 : Box 0 1 0 false 1 1 firstCut firstCut secondCut := by
  apply Box.of_panel checkF001P0 (by decide +kernel)
  norm_num [Panel.fraction,pF001P0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF001P2 : Box 0 1 2 false firstCut 1 firstCut 1 firstCut := by
  apply Box.of_panel checkF001P2 (by decide +kernel)
  norm_num [Panel.fraction,pF001P2,firstCut,secondCut,edge,radiusNum,radiusDen]

end
end Shells.Example73
#print axioms Shells.Example73.boxF001P0
