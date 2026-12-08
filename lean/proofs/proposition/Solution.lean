-- trureturing-ref: b89bb4cfce96ac716857dc8d6ff588befbf65ffd
import Target
import D5.S3.Combinatorics.Permutation.BlitvicKammounSteingrimsson14325Core

private theorem exactFourDivisibility (j : ℕ) (hj : 1 ≤ j) :
    (¬ 4 ∣ BKS14325DivisibleByFour.count j) ↔
      ∃ i p : ℕ, p ≤ i ∧ j + 1 = 2 ^ i + 2 ^ p :=
  D5.S3.Combinatorics.Permutation.BlitvicKammounSteingrimsson14325Core.count_mod_four_iff j hj

theorem wishpool_solution : wishpool_target_prop := by
  intro j hj hOutside
  by_contra hNotDivisible
  exact hOutside ((exactFourDivisibility j hj).mp hNotDivisible)
