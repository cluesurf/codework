def address : String := "Line 1
Line 2"

def lines : List String :=
  address.splitOn "\n"

def lineCount : Nat :=
  lines.length
