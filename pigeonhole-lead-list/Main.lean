import Mathlib.Data.Fintype.Card

theorem pigeonhole (n : ℕ) (f : Fin (n + 1) → Fin n) : ¬ Function.Injective f := by
  intro h
  have : Fintype.card (Fin (n + 1)) ≤ Fintype.card (Fin n) :=
    Fintype.card_le_of_injective f h
  simp only [Fintype.card_fin] at this
  omega
