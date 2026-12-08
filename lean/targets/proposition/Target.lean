import Mathlib

/-- The ranks of 14325, with positions and values numbered from zero. -/
def BKS14325DivisibleByFour.pattern : Fin 5 → Fin 5 :=
  ![0, 3, 2, 1, 4]

/-- Position `a` of window `t` in the overlap-two packing. -/
def BKS14325DivisibleByFour.windowIndex (j : ℕ) (t : Fin j) (a : Fin 5) :
    Fin (5 + (j - 1) * 3) :=
  ⟨t.val * 3 + a.val, by omega⟩

/-- Every prescribed window has the strict relative order of 14325.
Occurrences at any other starting position are allowed. -/
def BKS14325DivisibleByFour.packs (j : ℕ)
    (w : Equiv.Perm (Fin (5 + (j - 1) * 3))) : Prop :=
  ∀ (t : Fin j) (a b : Fin 5),
    (w (BKS14325DivisibleByFour.windowIndex j t a) <
      w (BKS14325DivisibleByFour.windowIndex j t b) ↔
      BKS14325DivisibleByFour.pattern a < BKS14325DivisibleByFour.pattern b)

/-- The number of actual permutations satisfying the prescribed windows. -/
noncomputable def BKS14325DivisibleByFour.count (j : ℕ) : ℕ :=
  Nat.card {w : Equiv.Perm (Fin (5 + (j - 1) * 3)) //
    BKS14325DivisibleByFour.packs j w}

/-- Blitvić–Kammoun–Steingrímsson, arXiv:2610.29846v1, §7 item 11,
second assertion. -/
def wishpool_target_prop : Prop :=
  ∀ j : ℕ, 1 ≤ j →
    (¬ ∃ i p : ℕ, p ≤ i ∧ j + 1 = 2 ^ i + 2 ^ p) →
    4 ∣ BKS14325DivisibleByFour.count j
