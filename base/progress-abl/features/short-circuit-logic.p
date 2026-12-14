/* AND and OR short-circuit left-to-right when the left operand fixes the outcome */
DEFINE VARIABLE probeCount AS INTEGER INITIAL 0 NO-UNDO.

FUNCTION probeSideEffect RETURNS LOGICAL ():
    probeCount = probeCount + 1.
    RETURN TRUE.
END FUNCTION.

FUNCTION safeDivides RETURNS LOGICAL (INPUT divisor AS INTEGER, INPUT dividend AS INTEGER):
    RETURN divisor <> 0 AND (dividend MODULO divisor = 0).
END FUNCTION.

DEFINE VARIABLE divResult AS LOGICAL NO-UNDO.
DEFINE VARIABLE orResult  AS LOGICAL NO-UNDO.

divResult = safeDivides(0, 10).
orResult  = TRUE OR probeSideEffect().
PUT UNFORMATTED STRING(divResult) " " STRING(orResult) " probes=" STRING(probeCount) SKIP.
