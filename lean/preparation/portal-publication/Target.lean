import Mathlib

open scoped BigOperators ComplexOrder

/-- The common classical versions of three perfectly distinguishable states on `ℂ⁴`. -/
def korzekwaThreeDistinguishabilityInRegion (p : Fin 4 → ℝ) : Prop :=
  ((∀ k, 0 ≤ p k) ∧ ∑ k, p k = 1) ∧
    ∃ ρ : Fin 3 → Matrix (Fin 4) (Fin 4) ℂ,
      (∀ i, (ρ i).PosSemidef ∧ Matrix.trace (ρ i) = 1) ∧
      (∀ i j, i ≠ j → ρ i * ρ j = 0) ∧
      ∀ i k, (Matrix.diag (ρ i) k).re = p k

/-- The centre of the face opposite coordinate `j` in the probability simplex. -/
noncomputable def korzekwaThreeDistinguishabilityFaceCentre (j k : Fin 4) : ℝ :=
  if k = j then 0 else 1 / 3

/-- The representation from Eq. (30) for an ordered family of face centres. -/
def korzekwaThreeDistinguishabilityProductForm
    (f : Fin 4 → Fin 4 → ℝ) (p : Fin 4 → ℝ) : Prop :=
  ∃ a b : ℝ, 0 ≤ a ∧ a ≤ 1 ∧ 0 ≤ b ∧ b ≤ 1 ∧
    p = (a * b) • f 0 + (a * (1 - b)) • f 1 +
      ((1 - a) * b) • f 2 + ((1 - a) * (1 - b)) • f 3

/-- The conjectured inclusion of the three-distinguishability region in the Eq. (30) family. -/
def wishpool_target_prop : Prop :=
  ∃ σ : Equiv.Perm (Fin 4), ∀ p, korzekwaThreeDistinguishabilityInRegion p →
    korzekwaThreeDistinguishabilityProductForm
      (fun i => korzekwaThreeDistinguishabilityFaceCentre (σ i)) p
