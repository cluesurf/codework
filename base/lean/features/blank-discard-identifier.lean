def secondValue (pair : α × β) : β :=
  let (_, second) := pair
  second

def secondNumber : Nat := secondValue (10, 42)
def secondWord : String := secondValue ("skip", "keep")
