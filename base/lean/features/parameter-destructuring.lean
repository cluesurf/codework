structure Point where
  x : Int
  y : Int

def manhattan : Point → Nat
  | { x, y } => x.natAbs + y.natAbs

def distanceOne : Nat := manhattan { x := -3, y := 4 }
def distanceTwo : Nat := manhattan { x := 0, y := 5 }
