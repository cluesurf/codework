structure Meters where
  value : Int
  deriving Repr

instance : Coe Int Meters where
  coe n := { value := n }

def walkDistance (distance : Meters) : String :=
  s!"{distance.value}m"

def coercedCall : String := walkDistance (5 : Int)
def explicitCall : String := walkDistance (Meters.mk 12)
