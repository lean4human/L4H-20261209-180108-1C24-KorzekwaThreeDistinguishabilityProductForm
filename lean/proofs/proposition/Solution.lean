-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Measurements.ThreeDistinguishabilityProductRefutation

open D5.S3.Quantum.Measurements.ThreeDistinguishabilityProductRefutation
  (InRegion ProductForm claim)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, korzekwaThreeDistinguishabilityInRegion,
    korzekwaThreeDistinguishabilityProductForm, korzekwaThreeDistinguishabilityFaceCentre,
    claim, InRegion, ProductForm, D5.S3.QuantumBounds.RebitExclusionDistance.target.eq_1,
    eq_comm, one_div] using
    D5.S3.Quantum.Measurements.ThreeDistinguishabilityProductRefutation.result
