import Faces
/-!
A shell system uses a deterministic monotone tag on [1,L).  Neither continuity of
the angular interaction across a cut nor differentiability across a cut is needed.
Only one face for each distinct lower endpoint is imposed, including repeated tags.
-/
namespace Shells
noncomputable section
open Set
set_option autoImplicit false
set_option maxHeartbeats 1800000

theorem cos_exchange (x y z : ℝ) : cosine x y z = cosine y x z := by
  rw [cosine, cosine, add_comm (x^2) (y^2), mul_assoc, mul_comm x y, ← mul_assoc]

/-- The data are split from the tests, so the latter remain explicit propositions. -/
structure Partition where
  k : ℕ
  L : ℝ
  split : ℝ
  lo : ℕ → ℝ
  hi : ℕ → ℝ
  tag : ℝ → ℕ
  R : ℝ → ℝ
  R' : ℝ → ℝ
  W : ℕ → ℕ → ℝ → ℝ
  symmetric : ∀ i j, W i j = W j i
  zero : lo 0 = 1
  split_ge : 1 ≤ split
  small : L^2 ≤ 2
  in_range : ∀ r ∈ Ico 1 L, tag r < k
  in_band : ∀ r ∈ Ico 1 L, r ∈ Icc (lo (tag r)) (hi (tag r))
  ordered : MonotoneOn tag (Ico 1 L)
  long : ∀ r ∈ Ico 1 L, tag r ≠ 0 → split ≤ r
  bounded : ∀ i, i < k → (hi i)^2 ≤ 2

namespace Partition
variable (P : Partition)

def interior (i j : ℕ) (x y z : ℝ) : Prop :=
  cyc P.R (P.W 0 i) (P.W 0 j) (P.W i j) x y z ≤ 0 ∧
  (i ≠ 0 → P.W 0 i (cosine x y z) * P.R z + P.W 0 j (cosine x z y) * P.R y ≤ 0)

/-- One face for 000, two for 00j, four inequalities for 0jj with j>0 and
six for 0ij with distinct positive i,j. The two-term version is built into interior. -/
structure Tests : Prop where
  profile : Profile P.R P.R' P.L
  near : ∀ j, j < P.k → Cross (P.W 0 j) P.L
  shortSign : ∀ i j, i < P.k → j < P.k → ∀ u ∈ Icc (-1) (1/2), P.W i j u ≤ 0
  far : ∀ i j, i < P.k → j < P.k → i ≠ 0 → j ≠ 0 →
    ∀ u ∈ Icc (-1) (cosine (P.hi i) (P.hi j) P.split), P.W i j u ≤ 0
  first : ∀ i j, i ≤ j → j < P.k →
    ∀ y ∈ Icc (P.lo i) (P.hi i), ∀ z ∈ Icc (P.lo j) (P.hi j), P.interior i j 1 y z
  second : ∀ i j, i ≤ j → j < P.k → i ≠ 0 →
    ∀ x ∈ Icc 1 (P.hi 0), ∀ z ∈ Icc (P.lo j) (P.hi j), P.interior i j x (P.lo i) z
  third : ∀ i j, i < j → j < P.k →
    ∀ x ∈ Icc 1 (P.hi 0), ∀ y ∈ Icc (P.lo i) (P.hi i), P.interior i j x y (P.lo j)

variable {P}

theorem swap_first {j : ℕ} {x y z : ℝ} (h : P.interior 0 j y x z) :
    P.interior 0 j x y z := by
  refine ⟨?_,fun q => (q rfl).elim⟩
  have t := h.1
  unfold cyc at t ⊢
  rw [cos_exchange y x z] at t
  linarith only [t]

theorem swap_last {i : ℕ} {x y z : ℝ} (h : P.interior i i x z y) :
    P.interior i i x y z := by
  constructor
  · have t := h.1
    unfold cyc at t ⊢
    rw [cos_exchange z y x] at t
    linarith only [t]
  · intro p
    exact (add_comm _ _).trans_le (h.2 p)

theorem first_or_second (h : P.Tests) {i j : ℕ} (ij : i ≤ j) (hj : j < P.k)
    {x z : ℝ} (hx : x ∈ Icc 1 (P.hi 0)) (hz : z ∈ Icc (P.lo j) (P.hi j)) :
    P.interior i j x (P.lo i) z := by
  by_cases hi : i = 0
  · subst i
    rw [P.zero]
    exact swap_first (h.first 0 j ij hj _ (by simpa only [P.zero] using hx) _ hz)
  · exact h.second i j ij hj hi _ hx _ hz

/-- Recover every boundary face, including tied shells, from the reduced list. -/
theorem all_faces (h : P.Tests) {i j : ℕ} (ij : i ≤ j) (hj : j < P.k)
    (x : ℝ) (hx : x ∈ Icc 1 (P.hi 0)) (y : ℝ) (hy : y ∈ Icc (P.lo i) (P.hi i))
    (z : ℝ) (hz : z ∈ Icc (P.lo j) (P.hi j))
    (hit : x = 1 ∨ y = P.lo i ∨ z = P.lo j) : P.interior i j x y z := by
  rcases hit with a|b|c
  · subst x
    exact h.first i j ij hj _ hy _ hz
  · subst y
    exact first_or_second h ij hj hx hz
  · subst z
    rcases lt_or_eq_of_le ij with lt|eq
    · exact h.third i j lt hj _ hx _ hy
    · subst j
      exact swap_last (first_or_second h le_rfl hj hx hy)

end Partition
end
end Shells
#print axioms Shells.Partition.all_faces
