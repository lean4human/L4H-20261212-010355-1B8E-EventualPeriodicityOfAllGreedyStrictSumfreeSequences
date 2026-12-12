import Mathlib

def wishpool_target_prop : Prop :=
  let isGreedy (t : ℕ) (seeds : Fin t → ℕ) (s : ℕ → ℕ) : Prop :=
    StrictMono s ∧
      (∀ i : Fin t, s i.val = seeds i) ∧
      ∀ n : ℕ, t ≤ n →
        IsLeast
          {x : ℕ | s (n - 1) < x ∧
            ∀ A : Finset ℕ, A ⊆ Finset.range n → A.card = t → x ≠ Finset.sum A s}
          (s n)
  ∀ (t : ℕ) (seeds : Fin t → ℕ), 1 ≤ t →
    StrictMono seeds → (∀ i : Fin t, 0 < seeds i) →
    ∃ s : ℕ → ℕ, isGreedy t seeds s ∧
      ∃ K m : ℕ, 0 < K ∧ 0 < m ∧
        ∀ x : ℕ, K ≤ x → (x ∈ Set.range s ↔ x + m ∈ Set.range s)
