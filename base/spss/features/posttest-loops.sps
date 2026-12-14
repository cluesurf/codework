DATA LIST FREE / n (F8.0).
BEGIN DATA
0
409
END DATA.
COMPUTE cur = n.
COMPUTE digits = 0.
LOOP.
  COMPUTE digits = digits + 1.
  COMPUTE cur = TRUNC(cur / 10).
END LOOP IF (cur = 0).
LIST VARIABLES=n digits.
EXECUTE.
