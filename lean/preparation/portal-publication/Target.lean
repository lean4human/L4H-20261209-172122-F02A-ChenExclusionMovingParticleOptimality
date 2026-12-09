import Mathlib

open Finset

/-- Symmetric nonnegative weights represent conductances. -/
def ChenMovingParticle.IsConductance {v : Type} (c : v → v → ℝ) : Prop :=
  (∀ u w, 0 ≤ c u w) ∧ ∀ u w, c u w = c w u

/-- Exchange the occupations at two vertices. -/
def ChenMovingParticle.swap {v : Type} [DecidableEq v] (x y : v)
    (ζ : v → Fin 2) : v → Fin 2 :=
  ζ ∘ Equiv.swap x y

/-- Change in an observable under a pairwise exchange. -/
noncomputable def ChenMovingParticle.grad {v : Type} [DecidableEq v] (x y : v)
    (f : (v → Fin 2) → ℝ) (ζ : v → Fin 2) : ℝ :=
  f (ChenMovingParticle.swap x y ζ) - f ζ

/-- Probability mass under the product Bernoulli law with common density. -/
noncomputable def ChenMovingParticle.bernoulli {v : Type} [Fintype v]
    (α : ℝ) (ζ : v → Fin 2) : ℝ :=
  ∏ z, if ζ z = 1 then α else 1 - α

noncomputable def ChenMovingParticle.expect {v : Type} [Fintype v] (α : ℝ)
    (f : (v → Fin 2) → ℝ) : ℝ := by
  classical
  exact dotProduct (ChenMovingParticle.bernoulli α) f

/-- The edge-based exclusion Dirichlet energy written as an ordered-pair sum. -/
noncomputable def ChenMovingParticle.exclusionEnergy {v : Type} [Fintype v] [DecidableEq v]
    (c : v → v → ℝ) (α : ℝ) (f : (v → Fin 2) → ℝ) : ℝ :=
  (1 / 2) * ((1 / 2) * ∑ u, ∑ w,
    c u w * ChenMovingParticle.expect α (fun ζ => ChenMovingParticle.grad u w f ζ ^ 2))

/-- The electrical Dirichlet energy written as an ordered-pair sum. -/
noncomputable def ChenMovingParticle.electricEnergy {v : Type} [Fintype v]
    (c : v → v → ℝ) (h : v → ℝ) : ℝ :=
  (1 / 2) * ∑ u, ∑ w, c u w * (h u - h w) ^ 2

/-- Effective conductance from potentials with unit voltage drop. -/
noncomputable def ChenMovingParticle.effectiveConductance {v : Type} [Fintype v]
    (c : v → v → ℝ) (x y : v) : ℝ :=
  sInf {e | ∃ h : v → ℝ, h x = 1 ∧ h y = 0 ∧ e = ChenMovingParticle.electricEnergy c h}

/-- The sharpness direction of Chen's finite-graph moving particle conjecture. -/
def wishpool_target_prop : Prop :=
  ∀ (v : Type) [Fintype v] [DecidableEq v] (c : v → v → ℝ),
    ChenMovingParticle.IsConductance c →
    ∀ x y : v, x ≠ y → ∀ α : ℝ, 0 < α → α < 1 → ∀ k : ℝ,
      (∀ f : (v → Fin 2) → ℝ,
        (1 / 2) * ChenMovingParticle.expect α (fun ζ => ChenMovingParticle.grad x y f ζ ^ 2) ≤
          k * ChenMovingParticle.exclusionEnergy c α f) →
      1 ≤ k * ChenMovingParticle.effectiveConductance c x y
