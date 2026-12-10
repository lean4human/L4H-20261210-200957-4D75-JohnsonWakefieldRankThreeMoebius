import Mathlib

open Polynomial
open scoped BigOperators

/-- The flats of a matroid, ordered by inclusion. -/
abbrev JohnsonWakefieldQ619.Flats {α : Type*} (M : Matroid α) :=
  {F : Set α // M.IsFlat F}

/-- The rank of a flat, as a natural number in the finite setting. -/
noncomputable def JohnsonWakefieldQ619.rank {α : Type*} (M : Matroid α) (F : Set α) : ℕ :=
  (M.eRk F).toNat

/-- Definition 5.1, imposed on every weakly increasing triple of flats. -/
def JohnsonWakefieldQ619.IsJFunction {α : Type*} (M : Matroid α)
    (J : JohnsonWakefieldQ619.Flats M → JohnsonWakefieldQ619.Flats M → JohnsonWakefieldQ619.Flats M → ℤ) : Prop := by
  classical
  exact ∀ x y z : JohnsonWakefieldQ619.Flats M, x ≤ y → y ≤ z →
    (∑ᶠ (a : JohnsonWakefieldQ619.Flats M) (_ : x ≤ a ∧ a ≤ y)
      (b : JohnsonWakefieldQ619.Flats M) (_ : y ≤ b ∧ b ≤ z), J a y b) =
        if x = y ∧ y = z then 1 else 0

/-- The J-Möbius polynomial of the lattice of flats in Definition 6.2. -/
noncomputable def JohnsonWakefieldQ619.moebiusPolynomial {α : Type*} (M : Matroid α)
    (J : JohnsonWakefieldQ619.Flats M → JohnsonWakefieldQ619.Flats M → JohnsonWakefieldQ619.Flats M → ℤ) : ℤ[X] :=
  ∑ᶠ (x : JohnsonWakefieldQ619.Flats M) (y : JohnsonWakefieldQ619.Flats M)
    (z : JohnsonWakefieldQ619.Flats M) (_ : x ≤ y ∧ y ≤ z),
      C (J x y z) * X ^ (3 * JohnsonWakefieldQ619.rank M M.E -
        JohnsonWakefieldQ619.rank M x.1 - JohnsonWakefieldQ619.rank M y.1 -
        JohnsonWakefieldQ619.rank M z.1)

/-- Every two distinct elements of the ground set lie in a common circuit. -/
def JohnsonWakefieldQ619.Connected {α : Type*} (M : Matroid α) : Prop :=
  ∀ e ∈ M.E, ∀ f ∈ M.E, e ≠ f → ∃ C, M.IsCircuit C ∧ e ∈ C ∧ f ∈ C

/-- The modular rank equality holds for every pair of flats. -/
def JohnsonWakefieldQ619.Modular {α : Type*} (M : Matroid α) : Prop :=
  ∀ F G : Set α, M.IsFlat F → M.IsFlat G →
    M.eRk F + M.eRk G = M.eRk (F ∪ G) + M.eRk (F ∩ G)

/-- Question 6.19, with the existential direction posed in the paper. -/
def wishpool_target_prop : Prop :=
  ∃ (α : Type) (_ : Finite α) (M : Matroid α),
    M.eRank = 3 ∧ JohnsonWakefieldQ619.Connected M ∧ ¬ JohnsonWakefieldQ619.Modular M ∧
      ∃ J : JohnsonWakefieldQ619.Flats M → JohnsonWakefieldQ619.Flats M →
          JohnsonWakefieldQ619.Flats M → ℤ,
        JohnsonWakefieldQ619.IsJFunction M J ∧
          (JohnsonWakefieldQ619.moebiusPolynomial M J).eval (-1) = 0
