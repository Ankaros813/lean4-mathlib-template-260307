import Mathlib
open Finset

theorem sum_formula (n : Nat) :
    ((range (n + 1)).sum (fun i => i)) * 2 = n * (n + 1) := by
  simpa [Nat.mul_comm] using Finset.sum_range_id_mul_two (n + 1)
