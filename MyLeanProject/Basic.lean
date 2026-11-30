module

import Mathlib

example (a b : ℕ) : a + b = b + a := by
  omega

#check Nat.add_comm
#check Real.sqrt
