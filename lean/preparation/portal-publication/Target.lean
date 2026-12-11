import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ X Y : Set ℕ,
    X.Nonempty →
    (∀ x ∈ X, Even x ∧ 4 ≤ x) →
    Y.Nonempty →
    (∀ y ∈ Y, Odd y ∧ 5 ≤ y) →
    let cutSet : Set ℕ := ({1} : Set ℕ) ∪ X ∪ Y
    let optionValues (nimValue : ℕ → ℕ) (n : ℕ) : Set ℕ :=
      {value | ∃ d ∈ cutSet, ∃ parts : Fin (d + 1) → ℕ,
        (∀ i, 1 ≤ parts i) ∧ (∑ i, parts i) = n ∧
          value = (List.ofFn fun i => nimValue (parts i)).foldr (· ^^^ ·) 0}
    ∃ nimValue : ℕ → ℕ,
      (∀ n : ℕ, 1 ≤ n → nimValue n = sInf ((optionValues nimValue n)ᶜ)) ∧
      ∃ period saltus : ℕ, 0 < period ∧ 0 < saltus ∧
        ∀ n : ℕ, 1 ≤ n → nimValue (n + period) = nimValue n + saltus
