import Mathlib

open scoped BigOperators

/-- OEIS A284005 from the binary digit weights of successive quotients by two. -/
def kurkovA284005 : ℕ → ℕ
  | 0 => 1
  | n + 1 => (1 + (Nat.digits 2 (n + 1)).sum) * kurkovA284005 ((n + 1) / 2)
termination_by n => n
decreasing_by omega

/-- Kurkov's binomial identity for A284005. -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ,
    kurkovA284005 (2 ^ m * (2 * n + 1)) =
      ∑ k ∈ Finset.range (m + 2), Nat.choose (m + 1) k * kurkovA284005 (2 ^ k * n)
