import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.BigOperators.Group.Finset.Defs

/-- Handshake lemma core: any finite multiset of handshake-counts with
even sum contains an even number of odd entries. -/
theorem handshake_parity (n : ℕ) (c : Fin n → ℕ)
    (h : Even (∑ i : Fin n, c i)) :
    Even (Fintype.card {i : Fin n // Odd (c i)}) := by
  sorry
