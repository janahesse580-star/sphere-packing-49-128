import Euler01
import Euler02
import Euler03
import Euler04
import Euler05
import Euler06
import Euler07
import Euler08
import Euler09
import Euler10
import Euler11
import Euler12
import Euler13
import Euler14
import Euler15
import Euler16

set_option maxHeartbeats 24000000
set_option maxRecDepth 80000
set_option autoImplicit false
namespace Shells
def receipts : List Receipt := [
  euler49,
  euler50,
  euler51,
  euler52,
  euler53,
  euler54,
  euler55,
  euler56,
  euler57,
  euler58,
  euler59,
  euler60,
  euler61,
  euler62,
  euler63,
  euler64,
  euler65,
  euler66,
  euler67,
  euler68,
  euler69,
  euler70,
  euler71,
  euler72,
  euler73,
  euler74,
  euler75,
  euler76,
  euler77,
  euler78,
  euler79,
  euler80,
  euler81,
  euler82,
  euler83,
  euler84,
  euler85,
  euler86,
  euler87,
  euler88,
  euler89,
  euler90,
  euler91,
  euler92,
  euler93,
  euler94,
  euler95,
  euler96,
  euler97,
  euler98,
  euler99,
  euler100,
  euler101,
  euler102,
  euler103,
  euler104,
  euler105,
  euler106,
  euler107,
  euler108,
  euler109,
  euler110,
  euler111,
  euler112,
  euler113,
  euler114,
  euler115,
  euler116,
  euler117,
  euler118,
  euler119,
  euler120,
  euler121,
  euler122,
  euler123,
  euler124,
  euler125,
  euler126,
  euler127,
  euler128]

theorem table_match : receipts.map Receipt.r = inputs := by rfl
theorem dimensions_exact : (receipts.map Receipt.r).map Row.n = List.range' 49 80 := by
  rw [table_match,dimensions]
theorem hasReceipt (r : Row) (h : r ∈ inputs) : ∃ e ∈ receipts, e.r = r := by
  rw [← table_match] at h
  exact List.mem_map.mp h
end Shells
#print axioms Shells.table_match
#print axioms Shells.dimensions_exact
#print axioms Shells.hasReceipt
#print axioms Shells.Receipt.bound
#print axioms Shells.Example72.packing
