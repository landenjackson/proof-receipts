import Mathlib.NumberTheory.ArithmeticFunction.Misc

open ArithmeticFunction

/-- A perfect number equals the sum of its positive divisors (including itself), i.e. sigma(n) = 2n. Examples: 6 = 1+2+3, 28 = 1+2+4+7+14. -/
def IsPerfect (n : ℕ) : Prop := 0 < n ∧ sigma 1 n = 2 * n

theorem perfect_not_prime : ∀ n : ℕ, IsPerfect n → ¬ n.Prime := by
  intro n hn hp
  sorry
