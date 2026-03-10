theorem sum_formula (n : Nat) :
  2 * (Nat.sum (fun i => i) (Finset.range (n+1))) = n * (n+1) := by
  induction n with
  | zero =>
      simp
  | succ n ih =>
      simp [Nat.succ_eq_add_one]
