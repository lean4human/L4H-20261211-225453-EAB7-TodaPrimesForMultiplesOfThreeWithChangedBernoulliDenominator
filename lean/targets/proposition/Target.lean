import Mathlib

def wishpool_target_prop : Prop :=
  let todaPrimeCount : ℕ → ℕ := fun n =>
    ((Finset.range (4 * n + 2)).filter fun p =>
      p.Prime ∧ Odd p ∧ p - 1 ∣ 4 * n ∧ Nat.Coprime p (4 * n / (p - 1))).card
  ∀ m : ℕ, 0 < m →
    (bernoulli (12 * m)).den ≠ (bernoulli 12).den →
    todaPrimeCount 3 ≤ todaPrimeCount (3 * m)
