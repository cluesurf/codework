MACHINE AdderClosure
DEFINITIONS
  makeAdder(step) == (%x.(x : INT | x + step))
OPERATIONS
  res <-- testAddFive =
  BEGIN
    LET addFive BE addFive = makeAdder(5) IN
      res := addFive(7)
    END
  END
END
