def sumList (items : List Nat) : Nat :=
  items.foldl (· + ·) 0

def threadedSum (left right : List Nat) : IO Nat := do
  let leftTask ← IO.asTask (prio := .dedicated) (pure (sumList left))
  let rightTask ← IO.asTask (prio := .dedicated) (pure (sumList right))
  let leftSum ← IO.ofExcept leftTask.get
  let rightSum ← IO.ofExcept rightTask.get
  pure (leftSum + rightSum)

def main : IO Unit := do
  let total ← threadedSum [1, 2, 3] [4, 5, 6]
  IO.println total
