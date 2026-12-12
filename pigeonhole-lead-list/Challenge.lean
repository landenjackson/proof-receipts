import Mathlib.NumberTheory.ArithmeticFunction.Misc

/-! The Lead-List Theorem: put n + 1 leads into n follow-up slots and a collision is
forced - two leads share a slot. 38 emails, 37 days, duplicates guaranteed.
Classic pigeonhole: no injective map exists from Fin (n + 1) to Fin n. -/

theorem pigeonhole (n : ℕ) (f : Fin (n + 1) → Fin n) : ¬ Function.Injective f := by
  sorry
