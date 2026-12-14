def addFive (cell : IO.Ref Nat) : IO Unit :=
  cell.modify (· + 5)

def demoMutableRef : IO Nat := do
  let total ← IO.mkRef 10
  addFive total
  total.get
