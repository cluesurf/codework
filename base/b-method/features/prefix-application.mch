MACHINE PrefixEval
DEFINITIONS
  add(x, y) == (x + y);
  mul(x, y) == (x * y)
OPERATIONS
  res <-- computeScaled(a, b, c) =
  PRE a : INT & b : INT & c : INT
  THEN
    res := mul(add(a, b), c)
  END
END
