def deriveVersion (base : List Nat) (extra : Nat) : List Nat × List Nat :=
  let next := base ++ [extra]
  (base, next)

def versions : List Nat × List Nat :=
  deriveVersion [1, 2, 3] 4

theorem persistentCheck : versions = ([1, 2, 3], [1, 2, 3, 4]) :=
  rfl
