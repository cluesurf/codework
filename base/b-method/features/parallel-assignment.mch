MACHINE SwapValues
VARIABLES a, b
INVARIANT a : INT & b : INT
INITIALISATION
  a := 1 || b := 2
OPERATIONS
  swap =
  BEGIN
    a, b := b, a
  END
END
