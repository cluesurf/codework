DATA LIST FREE / n (F8.0).
BEGIN DATA
1
8
END DATA.
COMPUTE cur = n.
COMPUTE steps = 0.
LOOP IF (cur > 1).
  COMPUTE cur = TRUNC(cur / 2).
  COMPUTE steps = steps + 1.
END LOOP.
LIST VARIABLES=n steps.
EXECUTE.
