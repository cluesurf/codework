structure Pair (T : Type) where
  first : T
  second : T

-- An ordinary function taking a `Type` value and returning a concrete `Type`.
def PairOf (T : Type) : Type :=
  Pair T

def intPair : PairOf Int32 := { first := 4, second := 9 }
def boolPair : PairOf Bool := { first := true, second := false }

def pairSum : Int32 := intPair.first + intPair.second
def firstFlag : Bool := boolPair.first
