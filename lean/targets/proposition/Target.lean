import Mathlib

open scoped BigOperators

/-- The two assertions of OEIS A386381 Conjecture 2. -/
def wishpool_target_prop : Prop :=
  (∀ k m d : ℕ, 2 < d → d ∣ ordinaryEuler k →
    d ∣ ordinaryEuler (k + m * Nat.totient d)) ∧
  (∀ k m : ℕ, k ≠ 3 →
    ordinaryEuler k ∣ ordinaryEuler (k + m * Nat.totient (ordinaryEuler k)))
where
  ordinaryEuler : ℕ → ℕ
    | 0 => 1
    | 1 => 1
    | n + 2 =>
      ∑ i : Fin (n + 1), n.choose i * ordinaryEuler i * ordinaryEuler (n + 1 - i.val)
  termination_by n => n
