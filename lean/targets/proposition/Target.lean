import Mathlib

def wishpool_target_prop : Prop :=
  ∀ t : ℕ, ∃ n₀ : ℕ, ∀ n : ℕ, n₀ < n →
    ∃ s : Finset ℕ,
      (s : Set ℕ) ⊆ {a : ℕ | t < a ∧ ∃ k l : ℕ, a = 2 ^ k * 3 ^ l} ∧
      IsAntichain (· ∣ ·) (s : Set ℕ) ∧
      s.sum id = n
