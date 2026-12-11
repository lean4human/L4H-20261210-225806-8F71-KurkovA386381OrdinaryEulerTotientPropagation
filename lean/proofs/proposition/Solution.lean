-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Recurrence.Periodic.EulerDivisorPropagation

/- Use the TrureTuring modules at commit 5f1bb01d92f79c036c93b564d2a7931573620ef4. -/
open D5.S1.Recurrence.Periodic.EulerUpDownSource (E)
open D5.S1.Recurrence.Periodic.EulerDivisorPropagation (divisor_propagation particular)

private theorem ordinaryEuler_eq (n : ℕ) : wishpool_target_prop.ordinaryEuler n = E n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => rw [wishpool_target_prop.ordinaryEuler, E]
    | succ n =>
      cases n with
      | zero => rw [wishpool_target_prop.ordinaryEuler, E]
      | succ n =>
        change wishpool_target_prop.ordinaryEuler (n + 2) = E (n + 2)
        rw [wishpool_target_prop.ordinaryEuler, E]
        apply Finset.sum_congr rfl
        intro i _
        have hi : i.val < n + 1 := i.isLt
        rw [ih i.val (by omega), ih (n + 1 - i.val) (by omega)]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  simp only [ordinaryEuler_eq]
  exact ⟨divisor_propagation, particular⟩
