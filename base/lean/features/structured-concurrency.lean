def scopedSum : IO Nat := do
  let leftTask ← IO.asTask (pure (2 * 21))
  let rightTask ← IO.asTask (pure (1 + 1))
  -- Both child tasks are awaited before `scopedSum` returns.
  let left ← IO.ofExcept leftTask.get
  let right ← IO.ofExcept rightTask.get
  pure (left + right)

def main : IO Unit := do
  IO.println (← scopedSum)
