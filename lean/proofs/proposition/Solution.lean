-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Parity.IterateProductTwoThreeModFour

open PowerSeries
open D5.S1.Recurrence.Invariants.CompositionalIterateCongruence (iterate)
open D5.S1.Recurrence.Parity.IterateProductTwoThreeModFour
  (generatingSeries generating_equation generating_unique iterate_two_mod_four)

theorem wishpool_solution : wishpool_target_prop := by
  intro A h0 hA n hn
  have hSeries : A = generatingSeries :=
    generating_unique A h0 (by
      have hSub : PowerSeries.HasSubst A :=
        PowerSeries.HasSubst.of_constantCoeff_zero' h0
      have hAssoc :
          PowerSeries.subst A (PowerSeries.subst A A) =
            PowerSeries.subst (PowerSeries.subst A A) A :=
        PowerSeries.subst_comp_subst_apply hSub hSub A
      simpa only [iterate, subst_X (R := ℤ) hSub, hAssoc] using hA)
  rw [hSeries]
  have hSub : PowerSeries.HasSubst generatingSeries :=
    PowerSeries.HasSubst.of_constantCoeff_zero' generating_equation.1
  simpa only [iterate, subst_X (R := ℤ) hSub] using iterate_two_mod_four n hn
