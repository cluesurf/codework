MACHINE SafeMath
OPERATIONS
  res <-- safe_div(a, b) =
  PRE a : INT & b : INT & b /= 0
  THEN
    res := a / b
  END;
  res <-- guardedDiv(a, b) =
  PRE a : INT & b : INT
  THEN
    IF b /= 0 THEN res := a / b ELSE res := 0 END
  END
END
