MACHINE DoubleValue
OPERATIONS
  // Doubles the given integer input and returns the result
  res <-- doubleValue(n) =
  PRE n : INT
  THEN
    res := 2 * n // multiply input by 2
  END
END
