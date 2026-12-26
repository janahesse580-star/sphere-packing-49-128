import Values80
namespace Shells.Values
noncomputable section
open PackingM PackingM.Certificate
open scoped Real ENNReal
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 32000


theorem covered {r : Row} (m : r ∈ inputs) : ∃ b : Published, (r,b) ∈ comparisons := by
  rw [← complete] at m
  obtain ⟨⟨a,b⟩,h,e⟩ := List.mem_map.mp m
  change a = r at e
  exact ⟨b,e ▸ h⟩

/-- These are comparisons of the objective expressions only, with no
geometric hypothesis and no claim that the expressions are optimal. -/
theorem values80 (r : Row) (b : Published) (h : (r,b) ∈ comparisons) :
    r.n = b.n ∧ digit (r.raw-1) < proposal r ∧ proposal r < digit r.raw ∧
      digit r.raw < digit r.baseline ∧ digit r.baseline < reference r b ∧
      reference r b < digit (r.baseline+1) ∧
      digit r.raw < (1 - (b.drop:ℝ)/10^14) * reference r b := by
  have v := valid_pair r b h
  exact ⟨v.1,(new_value v).1,(new_value v).2,(decimal_gap v).2.1,(old_value v).1,
    (old_value v).2,margin v⟩

/-- For any row for which the analytic certificate has also been supplied,
the exact endpoint in the tabulation bounds the packing constant. -/
theorem exact_endpoint {r : Row} (m : r ∈ inputs) (S : Certificate r.n)
    (ratio : S.ratio = (r.p:ℝ)/r.q) (scale : S.a = (r.c:ℝ)/r.den) :
    SpherePackingConstant r.n < ENNReal.ofReal (digit r.raw) := by
  obtain ⟨b,h⟩ := covered m
  have v := valid_pair r b h
  have pos : 0 < digit r.raw := div_pos (by exact_mod_cast v.2.1) (by norm_num)
  exact lt_of_le_of_lt (realized v S ratio scale)
    ((ENNReal.ofReal_lt_ofReal_iff pos).mpr (new_value v).2)
end
end Shells.Values

#print axioms Shells.Values.values80
#print axioms Shells.Values.exact_endpoint
