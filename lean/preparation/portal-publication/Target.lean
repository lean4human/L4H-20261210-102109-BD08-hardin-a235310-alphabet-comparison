import Mathlib

/-- Indexed arrays with `n + 1` rows, `k + 1` columns, and entries from zero through `M`. -/
abbrev HardinA235310.Grid (M n k : ℕ) := Fin (n + 1) × Fin (k + 1) → Fin (M + 1)

/-- The absolute difference between the two diagonal sums is `S` in each contiguous block. -/
def HardinA235310.Legal {M n k : ℕ} (S : ℕ) (a : HardinA235310.Grid M n k) : Prop :=
  ∀ (r : Fin n) (c : Fin k),
    Int.natAbs
      (((a (r.castSucc, c.castSucc)).val : ℤ) + ((a (r.succ, c.succ)).val : ℤ) -
        (((a (r.castSucc, c.succ)).val : ℤ) + ((a (r.succ, c.castSucc)).val : ℤ))) = S

/-- Count legal arrays with each position distinguished. -/
noncomputable def HardinA235310.C (M S n k : ℕ) : ℕ :=
  Nat.card {a : HardinA235310.Grid M n k // HardinA235310.Legal S a}

/-- OEIS A235310, COMMENTS, for the three listed values of i. -/
def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ), 1 ≤ n → 1 ≤ k →
    HardinA235310.C 5 6 n k = HardinA235310.C 6 8 n k ∧
      HardinA235310.C 6 8 n k = HardinA235310.C 7 10 n k
