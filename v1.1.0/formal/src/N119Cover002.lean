import N119Stitch
import N119F002P0
import N119F002P2
namespace Shells.Example119
open PackingM Set
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3500000

theorem boxF002P0 : Box 0 2 0 false 1 1 firstCut secondCut edge := by
  apply Box.of_panel checkF002P0 (by decide +kernel)
  norm_num [Panel.fraction,pF002P0,firstCut,secondCut,edge,radiusNum,radiusDen]

theorem boxF002P2 : Box 0 2 2 false secondCut 1 firstCut 1 firstCut := by
  apply Box.of_panel checkF002P2 (by decide +kernel)
  norm_num [Panel.fraction,pF002P2,firstCut,secondCut,edge,radiusNum,radiusDen]

end
end Shells.Example119
#print axioms Shells.Example119.boxF002P0
