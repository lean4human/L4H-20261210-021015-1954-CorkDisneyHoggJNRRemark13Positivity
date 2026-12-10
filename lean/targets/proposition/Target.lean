import Mathlib.Analysis.InnerProductSpace.PiL2

open scoped BigOperators

/-- Equation (3) at μ = 0, written using the pole displacements. -/
noncomputable def jnrRemark13Rho0 {N : ℕ} (lam : Fin (N + 1) → ℝ)
    (y : Fin (N + 1) → EuclideanSpace ℝ (Fin 3)) : ℝ :=
  ∑ i, lam i ^ 2 / ‖y i‖ ^ 2

/-- The normalized sum over all ordered triples in Equation (18). -/
noncomputable def jnrRemark13TripleSum {N : ℕ} (lam : Fin (N + 1) → ℝ) (mu : ℝ)
    (y : Fin (N + 1) → EuclideanSpace ℝ (Fin 3)) : ℝ :=
  (1 / jnrRemark13Rho0 lam y) * ∑ i, ∑ j, ∑ k,
    lam i ^ 2 * lam j ^ 2 * lam k ^ 2 * inner ℝ (y j - y i) (y j - y k) /
      ((‖y i‖ ^ 2 + mu ^ 2) * (‖y j‖ ^ 2 + mu ^ 2) * ‖y j‖ ^ 2 * ‖y k‖ ^ 2)

/-- Cork and Disney-Hogg's Remark 13 for every allowed configuration. -/
def wishpool_target_prop : Prop :=
  ∀ (N : ℕ), 1 ≤ N →
    ∀ (lam : Fin (N + 1) → ℝ) (mu : ℝ)
      (a : Fin (N + 1) → EuclideanSpace ℝ (Fin 3)) (x : EuclideanSpace ℝ (Fin 3)),
      (∀ i, 0 < lam i) → 0 < mu → Function.Injective a → (∀ i, x ≠ a i) →
        0 < jnrRemark13TripleSum lam mu (fun i => a i - x)
