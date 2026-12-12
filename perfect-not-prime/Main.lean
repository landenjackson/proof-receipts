import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.NumberTheory.Divisors

open ArithmeticFunction

/-- A perfect number equals the sum of its positive divisors (including itself), i.e. sigma(n) = 2n. Examples: 6 = 1+2+3, 28 = 1+2+4+7+14. -/
def IsPerfect (n : ℕ) : Prop := 0 < n ∧ sigma 1 n = 2 * n

theorem perfect_not_prime : ∀ n : ℕ, IsPerfect n → ¬ n.Prime := by
  intro n hn hp
  obtain ⟨hn0, hs⟩ := hn
  have hlt : 1 < n := hp.one_lt
  rcases ne_or_eq n 1 with hne | h1
  · rw [sigma_one_apply, Nat.Prime.divisors hp, Finset.sum_pair (a := 1) (b := n)
      (show (1 : ℕ) ≠ n from by omega)] at hs
    omega
  · omega
