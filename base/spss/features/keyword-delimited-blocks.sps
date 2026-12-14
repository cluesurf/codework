DATA LIST FREE / n (F8.0).
BEGIN DATA
5
0
-3
END DATA.
STRING label (A10).
DO IF (n > 0).
  COMPUTE label = 'positive'.
ELSE IF (n < 0).
  COMPUTE label = 'negative'.
ELSE.
  COMPUTE label = 'zero'.
END IF.
LIST VARIABLES=n label.
EXECUTE.
