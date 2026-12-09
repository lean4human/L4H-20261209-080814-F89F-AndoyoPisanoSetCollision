-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Arith.AndoyoPisanoSetCollision

open D5.S3.Arith.AndoyoPisanoSetCollision

private theorem recurrence_agrees (a b : ℤ) :
    ∀ n : ℕ, AndoyoPisano.F a b n = F a b n
  | 0 => rfl
  | 1 => rfl
  | n + 2 => by
    rw [AndoyoPisano.F, F, recurrence_agrees a b (n + 1), recurrence_agrees a b n]

private theorem pisano_set_agrees (a b : ℤ) : AndoyoPisano.chi a b = chi a b := by
  have period_agrees (p : ℕ) : AndoyoPisano.pi p a b = pi p a b := by
    simp only [AndoyoPisano.pi, pi, AndoyoPisano.ScalarPeriod, ScalarPeriod, recurrence_agrees]
  have count_agrees (p : ℕ) (hp : p.Prime) (s : ℤ) :
      AndoyoPisano.signCount p hp a b s = signCount p hp a b s := by
    unfold AndoyoPisano.signCount signCount
    rw [period_agrees]
    apply congrArg Finset.card
    apply Finset.filter_congr
    intro n _
    rw [recurrence_agrees]
  simp only [AndoyoPisano.chi, chi, AndoyoPisano.K, K, count_agrees]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, pisano_set_agrees] using result
