DATA LIST FREE / code (A8).
BEGIN DATA
BKY
ZZZ
END DATA.
STRING city (A16).
DO IF (code = 'BKY').
  COMPUTE city = 'Berkeley'.
ELSE.
  COMPUTE city = ''.
END IF.
MISSING VALUES city ('').
IF (MISSING(city)) city = 'unknown'.
LIST VARIABLES=code city.
EXECUTE.
