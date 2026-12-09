import Mathlib

open scoped BigOperators Matrix Matrix.Norms.Operator

/- Definitions adapted from TrureTuring at b253d330cf4d798996da941c53ba792e34f46e40,
   D5/S3/Quantum/QuantumChannels/NoisyWernerHolevoLindbladEmbedding.lean. -/

/-- The noisy Werner–Holevo map on qutrit matrices. -/
noncomputable def RoofehKarimipourWernerHolevo.wernerHolevo (x : ℝ) :
    Module.End ℂ (Matrix (Fin 3) (Fin 3) ℂ) :=
  (1 - (x : ℂ)) • LinearMap.id -
    ((x : ℂ) / 2) • (Matrix.transposeLinearEquiv (Fin 3) (Fin 3) ℂ ℂ).toLinearMap +
    ((x : ℂ) / 2) • (Matrix.traceLinearMap (Fin 3) ℂ ℂ).smulRight 1

/-- A generator with a Hermitian Hamiltonian and finitely many GKSL jump matrices. -/
def RoofehKarimipourWernerHolevo.IsGKSLGenerator (G : Module.End ℂ (Matrix (Fin 3) (Fin 3) ℂ)) : Prop :=
  ∃ (m : ℕ) (H : Matrix (Fin 3) (Fin 3) ℂ)
    (V : Fin m → Matrix (Fin 3) (Fin 3) ℂ), H.IsHermitian ∧
      ∀ X, G X = -Complex.I • (H * X - X * H) +
        ∑ k, (V k * X * (V k)ᴴ - (1 / 2 : ℂ) •
          ((V k)ᴴ * V k * X + X * ((V k)ᴴ * V k)))

/-- The ordinary exponential in the matrix-unit basis, transported back to matrices. -/
noncomputable def RoofehKarimipourWernerHolevo.generatorExp (G : Module.End ℂ (Matrix (Fin 3) (Fin 3) ℂ)) :
    Module.End ℂ (Matrix (Fin 3) (Fin 3) ℂ) :=
  (LinearMap.toMatrixAlgEquiv (Matrix.stdBasis ℂ (Fin 3) (Fin 3))).symm
    (NormedSpace.exp
      (LinearMap.toMatrixAlgEquiv (Matrix.stdBasis ℂ (Fin 3) (Fin 3)) G))

/-- Embeddability on the source's remaining parameter interval. -/
def wishpool_target_prop : Prop :=
  ∀ x : ℝ, x ∈ Set.Icc 0 (2 / 3 : ℝ) →
    ((∃ G, RoofehKarimipourWernerHolevo.IsGKSLGenerator G ∧
      RoofehKarimipourWernerHolevo.generatorExp G = RoofehKarimipourWernerHolevo.wernerHolevo x) ↔ x = 0)
