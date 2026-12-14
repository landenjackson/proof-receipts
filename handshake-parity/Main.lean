import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.BigOperators.Group.Finset.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open Finset in
/-- Handshake lemma core: any finite multiset of handshake-counts with
even sum contains an even number of odd entries. -/
theorem handshake_parity (n : ℕ) (c : Fin n → ℕ)
    (h : Even (∑ i : Fin n, c i)) :
    Even (Fintype.card {i : Fin n // Odd (c i)}) := by
  classical
  have hterm : ∀ i : Fin n, c i % 2 = if Odd (c i) then 1 else 0 := by
    intro i
    by_cases hpar : Odd (c i)
    · rw [if_pos hpar, Nat.odd_iff.mp hpar]
    · rw [if_neg hpar]
      rw [Nat.odd_iff.not] at hpar
      omega
  have hsum : (univ.filter (fun i => Odd (c i))).card = ∑ i : Fin n, c i % 2 := by
    rw [Finset.card_eq_sum_ones, Finset.sum_filter]
    exact Finset.sum_congr rfl fun i _ => (hterm i).symm
  rw [Nat.even_iff] at h ⊢
  rw [Fintype.card_subtype (fun i => Odd (c i))]
  have hmod := Finset.sum_nat_mod univ 2 c
  rw [hsum, ← hmod]
  exact h
