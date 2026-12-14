MACHINE ApplyTwice
DEFINITIONS
  applyTwice(fn, val) == fn(fn(val))
OPERATIONS
  res <-- testApplyTwice =
  BEGIN
    res := applyTwice(%x.(x : INT | x + 3), 4)
  END
END
