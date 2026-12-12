import Mathlib.NumberTheory.ArithmeticFunction.Misc

/-! The Runway Theorem: stacking the first n odd blocks always builds a perfect square.
1 + 3 + 5 + ... + (2n - 1) = n^2. Examples: 1 = 1, 1 + 3 = 4, 1 + 3 + 5 = 9, 1 + 3 + 5 + 7 = 16. -/

theorem odd_sum_sq (n : ℕ) : ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2 := by
  sorry
