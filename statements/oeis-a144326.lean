import Mathlib

/-!
# OEIS A144326: the fourth and nineteenth polygonal ranks

Source: https://oeis.org/A144326
Credit: @AustinDotCodes

The entry conjectures that 191, 1217, 1559, and 1901 should be removed from
its conjectural list of excluded exponents. Each of these primes has a
predecessor that is both a fourth and a nineteenth polygonal number. We
formalize the witness question stated in that comment: whether some Mersenne
prime exponent has a predecessor with the same two polygonal ranks.
The polygon sizes can differ, and other polygonal ranks are allowed.
-/

namespace OMA.S_oeis_a144326

/-- The `rank`-th `sides`-gonal number, for `3 ≤ sides`. -/
def polygonal (sides rank : ℕ) : ℕ :=
  rank + (sides - 2) * Nat.choose rank 2

/-- The fourth and nineteenth polygonal ranks occur, possibly with different polygon sizes. -/
def HasFigurateRanks (value : ℕ) : Prop :=
  (∃ sides : ℕ, 3 ≤ sides ∧ polygonal sides 4 = value) ∧
  (∃ sides : ℕ, 3 ≤ sides ∧ polygonal sides 19 = value)

theorem main :
    ∃ p : ℕ, (2 ^ p - 1).Prime ∧ HasFigurateRanks (p - 1) := by
  sorry

end OMA.S_oeis_a144326
