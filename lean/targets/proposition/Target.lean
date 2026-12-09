import Mathlib.Data.Finset.Range
import Mathlib.NumberTheory.LegendreSymbol.Basic
import Mathlib.Order.Lattice.Nat

/-- The integer Fibonacci recurrence with initial terms `a` and `b`. -/
def AndoyoPisano.F (a b : ℤ) : ℕ → ℤ
  | 0 => a
  | 1 => b
  | n + 2 => F a b (n + 1) + F a b n

/-- A positive scalar period modulo `p` starting at index zero. -/
def AndoyoPisano.ScalarPeriod (p : ℕ) (a b : ℤ) (t : ℕ) : Prop :=
  0 < t ∧ ∀ n : ℕ, (F a b (n + t) : ZMod p) = (F a b n : ZMod p)

/-- The least positive scalar period modulo `p`. -/
noncomputable def AndoyoPisano.pi (p : ℕ) (a b : ℤ) : ℕ :=
  sInf {t | ScalarPeriod p a b t}

/-- Count the indices in the least period whose Legendre symbol is `s`. -/
noncomputable def AndoyoPisano.signCount (p : ℕ) (hp : p.Prime) (a b s : ℤ) : ℕ := by
  classical
  letI : Fact p.Prime := ⟨hp⟩
  exact ((Finset.range (pi p a b)).filter fun n => legendreSym p (F a b n) = s).card

/-- The Legendre count difference in the integers, including the zero class. -/
noncomputable def AndoyoPisano.K (p : ℕ) (hp : p.Prime) (a b : ℤ) : ℤ :=
  (signCount p hp a b 1 : ℤ) - (signCount p hp a b (-1) : ℤ) -
    (signCount p hp a b 0 : ℤ)

/-- The set of all Legendre count differences attained at odd primes. -/
def AndoyoPisano.chi (a b : ℤ) : Set ℤ :=
  {k | ∃ (p : ℕ) (hp : p.Prime), p ≠ 2 ∧ K p hp a b = k}

/-- Andoyo, arXiv:2601.10561v1, Question 5.3. -/
def wishpool_target_prop : Prop :=
  ∃ a₁ b₁ a₂ b₂ : ℤ,
    (a₁, b₁) ≠ (a₂, b₂) ∧ (a₁, b₁) ≠ (0, 0) ∧ (a₂, b₂) ≠ (0, 0) ∧
      AndoyoPisano.chi a₁ b₁ = AndoyoPisano.chi a₂ b₂
