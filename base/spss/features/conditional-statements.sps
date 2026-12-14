DATA LIST FREE / n (F8.0).
BEGIN DATA
7
0
-4
END DATA.
STRING log (A8).
DO IF (n > 0).
  COMPUTE log = 'pos'.
ELSE IF (n = 0).
  COMPUTE log = 'zero'.
ELSE.
  COMPUTE log = 'neg'.
END IF.
LIST VARIABLES=n log.
EXECUTE.
