DATA LIST FREE / name (A8) bonus (F8.0).
BEGIN DATA
Ada 10
Ben .
END DATA.
COMPUTE eq_null = ($SYSMIS = $SYSMIS).
COMPUTE null_and_f = ($SYSMIS AND 0).
COMPUTE null_or_t = ($SYSMIS OR 1).
SELECT IF (bonus NE 10).
LIST VARIABLES=name bonus eq_null null_and_f null_or_t.
EXECUTE.
