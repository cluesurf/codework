def base : Nat := 10

def addBase (x : Nat) : Nat :=
  x + base

def callWithShadowedBase : Nat :=
  let base := 100
  let _ := base
  addBase 5

theorem lexicalResult : callWithShadowedBase = 15 :=
  rfl
