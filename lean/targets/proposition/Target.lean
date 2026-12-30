import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Finset.Card

def sameKempnerValue (a b : ℕ) : Prop :=
  ∃ m : ℕ, 0 < m ∧ a ∣ m.factorial ∧ b ∣ m.factorial ∧
    ∀ j : ℕ, 0 < j → j < m → ¬ a ∣ j.factorial ∧ ¬ b ∣ j.factorial

def wishpool_target_prop : Prop :=
  ∀ i : Fin 21, ∃ K : Finset ℕ,
    K.card = ([1, 2, 2, 3, 0, 9, 3, 2, 5, 18, 2, 28, 9, 2, 1, 53, 2, 79, 5, 10, 23] : List ℕ).get i ∧
    ∀ k : ℕ, k ∈ K ↔ 1 ≤ k ∧ sameKempnerValue k (k + (i.val + 2))
