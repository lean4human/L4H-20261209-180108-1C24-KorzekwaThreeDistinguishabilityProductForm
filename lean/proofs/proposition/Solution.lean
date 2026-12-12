-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Measurements.ThreeDistinguishabilityProductRefutation

open D5.S3.Quantum.Measurements.ThreeDistinguishabilityProductRefutation (InRegion ProductForm)
open D5.S3.QuantumBounds.RebitExclusionDistance (target)

private theorem faceCentre_eq_upstream_target (j : Fin 4) :
    korzekwaThreeDistinguishabilityFaceCentre j = target j := by
  funext k
  by_cases h : k = j
  · subst k
    norm_num [korzekwaThreeDistinguishabilityFaceCentre,
      D5.S3.QuantumBounds.RebitExclusionDistance.target.eq_1]
  · have h' : j ≠ k := Ne.symm h
    norm_num [korzekwaThreeDistinguishabilityFaceCentre,
      D5.S3.QuantumBounds.RebitExclusionDistance.target.eq_1, h, h', one_div]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  rcases h with ⟨σ, hσ⟩
  apply D5.S3.Quantum.Measurements.ThreeDistinguishabilityProductRefutation.result
  refine ⟨σ, ?_⟩
  intro p hp
  have hRegion : korzekwaThreeDistinguishabilityInRegion p := by
    simpa only [korzekwaThreeDistinguishabilityInRegion, InRegion] using hp
  have hProduct := hσ p hRegion
  have hCentres : (fun i : Fin 4 => korzekwaThreeDistinguishabilityFaceCentre (σ i)) =
      (fun i : Fin 4 => target (σ i)) := by
    funext i
    exact faceCentre_eq_upstream_target (σ i)
  rw [hCentres] at hProduct
  simpa only [korzekwaThreeDistinguishabilityProductForm, ProductForm] using hProduct
