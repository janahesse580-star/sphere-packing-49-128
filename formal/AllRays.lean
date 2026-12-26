import AllEuler
import Proof01
import Proof02
import Proof03
import Proof04
import Proof05
import Proof06
import Proof07
import Proof08
import Proof09
import Proof10
import Proof11
import Proof12
import Proof13
import Proof14
import Proof15
import Proof16
namespace Shells
open PackingBase Form
set_option autoImplicit false
set_option maxHeartbeats 60000000
set_option maxRecDepth 80000

def rayTable : List RayRecord := [
  rays49,
  rays50,
  rays51,
  rays52,
  rays53,
  rays54,
  rays55,
  rays56,
  rays57,
  rays58,
  rays59,
  rays60,
  rays61,
  rays62,
  rays63,
  rays64,
  rays65,
  rays66,
  rays67,
  rays68,
  rays69,
  rays70,
  rays71,
  rays72,
  rays73,
  rays74,
  rays75,
  rays76,
  rays77,
  rays78,
  rays79,
  rays80,
  rays81,
  rays82,
  rays83,
  rays84,
  rays85,
  rays86,
  rays87,
  rays88,
  rays89,
  rays90,
  rays91,
  rays92,
  rays93,
  rays94,
  rays95,
  rays96,
  rays97,
  rays98,
  rays99,
  rays100,
  rays101,
  rays102,
  rays103,
  rays104,
  rays105,
  rays106,
  rays107,
  rays108,
  rays109,
  rays110,
  rays111,
  rays112,
  rays113,
  rays114,
  rays115,
  rays116,
  rays117,
  rays118,
  rays119,
  rays120,
  rays121,
  rays122,
  rays123,
  rays124,
  rays125,
  rays126,
  rays127,
  rays128]
theorem all_rays : rayTable.map RayRecord.T = receipts := by rfl
theorem ray_dimensions : ((rayTable.map RayRecord.T).map Receipt.r).map Row.n =
    List.range' 49 80 := by rw [all_rays,dimensions_exact]
theorem ray_exists (t : Receipt) (h : t ∈ receipts) : ∃ u ∈ rayTable, u.T = t := by
  rw [← all_rays] at h
  exact List.mem_map.mp h
end Shells
#print axioms Shells.all_rays
#print axioms Shells.ray_dimensions
#print axioms Shells.ray_exists
#print axioms Shells.RayRecord.bound
