import Mathlib

open scoped BigOperators

/-- The overlap threshold in Eq. (9) with unit time separation. -/
noncomputable def JonesAloyEntropy.gamma (e : ℝ) : ℝ :=
  if e < Real.pi / 2 then Real.cos e else 0

/-- The left-hand side of Eq. (8). -/
noncomputable def JonesAloyEntropy.fidelityExpression (C : ℝ × ℝ) : ℝ :=
  (Real.sqrt (1 + C.1) * Real.sqrt (1 + C.2) +
    Real.sqrt (1 - C.1) * Real.sqrt (1 - C.2)) / 2

def JonesAloyEntropy.quantumSet (e : ℝ) : Set (ℝ × ℝ) :=
  {C | -1 ≤ C.1 ∧ C.1 ≤ 1 ∧ -1 ≤ C.2 ∧ C.2 ≤ 1 ∧
    JonesAloyEntropy.gamma e ≤ JonesAloyEntropy.fidelityExpression C}

noncomputable def JonesAloyEntropy.binaryEntropyBits (p : ℝ) : ℝ :=
  -p * Real.logb 2 p - (1 - p) * Real.logb 2 (1 - p)

/-- The entropy of a correlation pair for equiprobable inputs. -/
noncomputable def JonesAloyEntropy.entropy (C : ℝ × ℝ) : ℝ :=
  (JonesAloyEntropy.binaryEntropyBits ((1 + C.1) / 2) +
    JonesAloyEntropy.binaryEntropyBits ((1 + C.2) / 2)) / 2

structure JonesAloyEntropy.Ensemble (n : ℕ) where
  weight : Fin n → ℝ
  corr : Fin n → ℝ × ℝ
  energy : Fin n → ℝ

/-- The feasible ensembles in Eq. (27). -/
def JonesAloyEntropy.Feasible {n : ℕ} (A : JonesAloyEntropy.Ensemble n)
    (C : ℝ × ℝ) (E : ℝ) : Prop :=
  (∀ i : Fin n, 0 ≤ A.weight i) ∧
  (∑ i : Fin n, A.weight i) = 1 ∧
  (∀ i : Fin n, 0 ≤ A.energy i) ∧
  (∀ i : Fin n, A.corr i ∈ JonesAloyEntropy.quantumSet (A.energy i)) ∧
  (∑ i : Fin n, A.weight i * (A.corr i).1) = C.1 ∧
  (∑ i : Fin n, A.weight i * (A.corr i).2) = C.2 ∧
  (∑ i : Fin n, A.weight i * A.energy i) = E

def JonesAloyEntropy.entropyValues (C : ℝ × ℝ) (E : ℝ) : Set ℝ :=
  {z | ∃ (n : ℕ) (A : JonesAloyEntropy.Ensemble n), JonesAloyEntropy.Feasible A C E ∧
    z = ∑ i : Fin n, A.weight i * JonesAloyEntropy.entropy (A.corr i)}

/-- An attained minimum of the entropy objective at every feasible observation. -/
def JonesAloyEntropy.IsSourceRoof (HStar : (ℝ × ℝ) → ℝ → ℝ) : Prop :=
  ∀ (E : ℝ), 0 ≤ E → ∀ (C : ℝ × ℝ), C ∈ JonesAloyEntropy.quantumSet E →
    IsLeast (JonesAloyEntropy.entropyValues C E) (HStar C E)

/-- The conjectured equality in Appendix E(ii), Lemma 3 of arXiv:2506.14526v3. -/
def wishpool_target_prop : Prop :=
  (∃ HStar : (ℝ × ℝ) → ℝ → ℝ, JonesAloyEntropy.IsSourceRoof HStar) ∧
  ∀ HStar : (ℝ × ℝ) → ℝ → ℝ, JonesAloyEntropy.IsSourceRoof HStar →
    ∀ E : ℝ, 0 ≤ E → E ≤ Real.pi / 2 →
      ∀ C : ℝ × ℝ, C ∈ JonesAloyEntropy.quantumSet E →
        HStar C E = HStar ((C.1 - C.2) / 2, -(C.1 - C.2) / 2) E
