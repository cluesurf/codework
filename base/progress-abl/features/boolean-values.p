/* LOGICAL is a strict boolean type distinct from integers */
DEFINE VARIABLE isReady  AS LOGICAL INITIAL TRUE  NO-UNDO.
DEFINE VARIABLE hasError AS LOGICAL INITIAL FALSE NO-UNDO.
DEFINE VARIABLE canRun   AS LOGICAL NO-UNDO.
DEFINE VARIABLE blocked  AS LOGICAL NO-UNDO.
DEFINE VARIABLE compare  AS LOGICAL NO-UNDO.

canRun  = isReady AND NOT hasError.
blocked = NOT isReady OR hasError.
compare = FALSE OR (3 > 5).

/* Using an integer like IF 1 THEN is a compile-time type error in ABL */
PUT UNFORMATTED STRING(canRun) " " STRING(blocked) " " STRING(compare) SKIP. /* yes no no */
