-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.JonesAloyEntropyConstancy

open D5.S3.Quantum

private theorem entropyValues_eq (C : ℝ × ℝ) (E : ℝ) :
    JonesAloyEntropy.entropyValues C E = JonesAloyEntropyConstancy.entropyValues C E := by
  apply Set.ext
  intro z
  constructor
  · rintro ⟨n, A, hA, hz⟩
    exact ⟨n, ⟨A.weight, A.corr, A.energy⟩, hA, hz⟩
  · rintro ⟨n, A, hA, hz⟩
    exact ⟨n, ⟨A.weight, A.corr, A.energy⟩, hA, hz⟩

private theorem isSourceRoof_iff (HStar : (ℝ × ℝ) → ℝ → ℝ) :
    JonesAloyEntropy.IsSourceRoof HStar ↔ JonesAloyEntropyConstancy.IsSourceRoof HStar := by
  constructor <;> intro h E hE C hC
  · rw [← entropyValues_eq]
    exact h E hE C hC
  · rw [entropyValues_eq]
    exact h E hE C hC

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨⟨HStar, hRoof⟩, hConst⟩
  apply JonesAloyEntropyConstancy.result
  refine ⟨⟨HStar, (isSourceRoof_iff HStar).mp hRoof⟩, ?_⟩
  intro R hR E hE hE' C hC
  exact hConst R ((isSourceRoof_iff R).mpr hR) E hE hE' C hC
