import Mathlib

def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℤ,
    PowerSeries.constantCoeff A = 0 →
    A = PowerSeries.X + A.subst A * PowerSeries.subst (A.subst A) A →
    ∀ n : ℕ, 2 < n →
      PowerSeries.coeff n (A.subst A) % 4 = 0
