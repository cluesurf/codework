structure Point where
  x : Nat
  y : Nat

def summary : String :=
  let { x, y } := Point.mk 3 4
  let (name, score) := ("Ada", 42)
  s!"{name}: {x + y + score}"
