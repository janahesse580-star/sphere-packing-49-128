import ToFaces72
/-! Integer inputs for the historical comparison in dimension 72.
The even and odd coefficient sums and the charge all have the same positive
denominator 37391978953474122478528301875280300324287463034556345014304867898295768316546788693921293664256. It cancels from the quotient. -/
namespace Shells.Example72.Reference
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 9000
set_option maxHeartbeats 5000000

def inputs72 : List ℤ := [
  18858771126118707944155220453508809859231826712023636267748258136803137569682021614582623278645,
  -18533207827355392568372605521940872133405188812334046767091505664978640982168511415444038413988]

def alternate : List ℤ → ℤ
  | [] => 0
  | x::xs => x - alternate xs

def numerator := inputs72.sum + 5218308324632320245482560950184437063908702230562569674963223867376406337173492938065104076800
def denominator := alternate inputs72

def a18 : ℝ :=
  (numerator:ℝ) / denominator *
    ((8810166771043533:ℝ) / (8*140737488355328))^36 / Nat.factorial 36

theorem total : numerator = 5543871623395635621265175881752374789735340130252159175619976339200902924687003137203688941457 := by decide +kernel
theorem alternating : denominator = 37391978953474100512527825975449681992637015524357683034839763801781778551850533030026661692633 := by decide +kernel
theorem fact : Nat.factorial 36 = 371993326789901217467999448150835200000000 := by decide +kernel

theorem bracket :
    (5833591700920164058192327174927088721079290799747663076:ℝ) / 10^65 < a18 ∧
    a18 < (5833591700920164058192327174927088721079290799747663077:ℝ) / 10^65 := by
  norm_num [a18,total,alternating,fact]

theorem reduction :
    ((58174635446087063849282367285061303 : ℝ) / 10^45) <
    (1 - (276470434310:ℝ)/10^14) * a18 := by
  norm_num [a18,total,alternating,fact]

end
end Shells.Example72.Reference
#print axioms Shells.Example72.Reference.reduction
#print axioms Shells.Example72.Reference.bracket
