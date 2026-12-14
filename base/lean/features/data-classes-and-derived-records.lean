structure Point where
  x : Int
  y : Int
  deriving BEq, Hashable, Repr

def origin : Point := { x := 3, y := 4 }
def samePoint : Bool := origin == { x := 3, y := 4 }
def moved : Point := { origin with y := 9 }
def formatted : String := reprStr moved
