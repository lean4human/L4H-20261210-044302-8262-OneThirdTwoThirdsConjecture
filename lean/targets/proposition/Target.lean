import Mathlib

/-- All order-preserving bijections to the finite chain of ranks. -/
noncomputable def OneThirdTwoThirds.linearExtensions (P : Type*) [Fintype P] [PartialOrder P] :
    Finset (P → Fin (Fintype.card P)) := by
  classical
  exact Finset.univ.filter (fun f => Function.Bijective f ∧ Monotone f)

/-- The proportion of linear extensions in which x precedes y. -/
noncomputable def OneThirdTwoThirds.precedesProbability {P : Type*} [Fintype P] [PartialOrder P]
    (x y : P) : ℚ := by
  classical
  let extensions := OneThirdTwoThirds.linearExtensions P
  exact ((extensions.filter (fun f => f x < f y)).card : ℚ) / (extensions.card : ℚ)

/-- The smaller of the probabilities of the two possible relative orders. -/
noncomputable def OneThirdTwoThirds.balance {P : Type*} [Fintype P] [PartialOrder P]
    (x y : P) : ℚ :=
  min (OneThirdTwoThirds.precedesProbability x y) (OneThirdTwoThirds.precedesProbability y x)

/-- Every finite poset with an incomparable pair has a pair of balance at least 1/3. -/
def wishpool_target_prop : Prop :=
  ∀ (P : Type*) [Fintype P] [PartialOrder P],
    (∃ a b : P, ¬ (a ≤ b) ∧ ¬ (b ≤ a)) →
      ∃ x y : P, x ≠ y ∧ (1 / 3 : ℚ) ≤ OneThirdTwoThirds.balance x y
