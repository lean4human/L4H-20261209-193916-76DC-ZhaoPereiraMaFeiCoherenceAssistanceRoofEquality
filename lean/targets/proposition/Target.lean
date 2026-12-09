import Mathlib

open scoped BigOperators ComplexOrder
open Matrix

/-- Symmetric concave functions on the probability simplex that vanish at its vertices. -/
def ZhaoPereiraMaFeiCoherence.IsCoherenceFunction {n : ℕ} (f : (Fin n → ℝ) → ℝ) : Prop :=
  ConcaveOn ℝ (stdSimplex ℝ (Fin n)) f ∧
    (∀ σ : Equiv.Perm (Fin n), ∀ p ∈ stdSimplex ℝ (Fin n), f (p ∘ σ) = f p) ∧
    ∀ i : Fin n, f (Pi.single i 1) = 0

/-- The squared amplitudes of a pure state in the reference basis. -/
noncomputable def ZhaoPereiraMaFeiCoherence.coherenceVector {n : ℕ} (ψ : Fin n → ℂ) : Fin n → ℝ :=
  fun i => Complex.normSq (ψ i)

/-- Finite ensembles of normalized pure states with the given density matrix. -/
def ZhaoPereiraMaFeiCoherence.IsDecomposition {n : ℕ}
    (ρ : Matrix (Fin n) (Fin n) ℂ) (k : ℕ)
    (p : Fin k → ℝ) (ψ : Fin k → Fin n → ℂ) : Prop :=
  (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
    (∀ j, ∑ i, Complex.normSq (ψ j i) = 1) ∧
    ρ = ∑ j, (p j : ℂ) • Matrix.vecMulVec (ψ j) (star (ψ j))

/-- All averages over the pure-state decompositions of the density matrix. -/
def ZhaoPereiraMaFeiCoherence.decompositionValues {n : ℕ}
    (f : (Fin n → ℝ) → ℝ) (ρ : Matrix (Fin n) (Fin n) ℂ) : Set ℝ :=
  {x | ∃ k p ψ, ZhaoPereiraMaFeiCoherence.IsDecomposition ρ k p ψ ∧
    x = ∑ j, p j * f (ZhaoPereiraMaFeiCoherence.coherenceVector (ψ j))}

noncomputable def ZhaoPereiraMaFeiCoherence.convexRoof {n : ℕ}
    (f : (Fin n → ℝ) → ℝ) (ρ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  sInf (ZhaoPereiraMaFeiCoherence.decompositionValues f ρ)

noncomputable def ZhaoPereiraMaFeiCoherence.assistance {n : ℕ}
    (f : (Fin n → ℝ) → ℝ) (ρ : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  sSup (ZhaoPereiraMaFeiCoherence.decompositionValues f ρ)

/-- A density matrix with purity different from one. -/
def ZhaoPereiraMaFeiCoherence.IsMixed {n : ℕ} (ρ : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1 ∧ (ρ * ρ).trace ≠ 1

/-- The universal strict inequality asked in arXiv:2103.08818v1, p. 8. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∀ f : (Fin n → ℝ) → ℝ, ZhaoPereiraMaFeiCoherence.IsCoherenceFunction f →
    (∃ p ∈ stdSimplex ℝ (Fin n), f p ≠ 0) →
    ∀ ρ : Matrix (Fin n) (Fin n) ℂ, ZhaoPereiraMaFeiCoherence.IsMixed ρ →
      ZhaoPereiraMaFeiCoherence.convexRoof f ρ < ZhaoPereiraMaFeiCoherence.assistance f ρ
