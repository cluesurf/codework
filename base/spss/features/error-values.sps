DATA LIST FREE / divisor (F8.0).
BEGIN DATA
5
0
END DATA.
COMPUTE result = (10 / divisor) + 5.
COMPUTE is_err = SYSMIS(result).
LIST VARIABLES=divisor result is_err.
EXECUTE.
