import N119Stitch
import N119F012P0
import N119F012P0D
import N119F012P1
import N119F012P1D
import N119F012P2
import N119F012P2D
namespace Shells.Example119
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF012P0 : Box 1 2 0 false 1 firstCut secondCut secondCut edge := by
  apply Box.of_panel checkF012P0 (by decide +kernel)
  norm_num [Panel.fraction,pF012P0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF012P0D : Box 1 2 0 true 1 firstCut secondCut secondCut edge := by
  apply Box.of_panel checkF012P0D (by decide +kernel)
  norm_num [Panel.fraction,pF012P0D,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF012P1 : Box 1 2 1 false firstCut 1 firstCut secondCut edge := by
  apply Box.of_panel checkF012P1 (by decide +kernel)
  norm_num [Panel.fraction,pF012P1,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF012P1D : Box 1 2 1 true firstCut 1 firstCut secondCut edge := by
  apply Box.of_panel checkF012P1D (by decide +kernel)
  norm_num [Panel.fraction,pF012P1D,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF012P2 : Box 1 2 2 false secondCut 1 firstCut firstCut secondCut := by
  apply Box.of_panel checkF012P2 (by decide +kernel)
  norm_num [Panel.fraction,pF012P2,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF012P2D : Box 1 2 2 true secondCut 1 firstCut firstCut secondCut := by
  apply Box.of_panel checkF012P2D (by decide +kernel)
  norm_num [Panel.fraction,pF012P2D,firstCut,secondCut,edge,radiusNum,radiusDen]

end
end Shells.Example119
#print axioms Shells.Example119.boxF012P0
