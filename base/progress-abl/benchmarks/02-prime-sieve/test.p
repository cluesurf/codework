/* Harness for Progress ABL prime sieve */
DEFINE VARIABLE hCode      AS HANDLE    NO-UNDO.
DEFINE VARIABLE cParam     AS CHARACTER NO-UNDO.
DEFINE VARIABLE iLimit     AS INTEGER   NO-UNDO INITIAL 1000000.
DEFINE VARIABLE iIters     AS INTEGER   NO-UNDO INITIAL 1.
DEFINE VARIABLE lSawLimit  AS LOGICAL   NO-UNDO INITIAL FALSE.
DEFINE VARIABLE iIdx       AS INTEGER   NO-UNDO.
DEFINE VARIABLE iCount     AS INT64     NO-UNDO.
DEFINE VARIABLE iLastPrime AS INT64     NO-UNDO.
DEFINE VARIABLE iSum       AS INT64     NO-UNDO.
DEFINE VARIABLE cTok       AS CHARACTER NO-UNDO.

cParam = TRIM(SESSION:PARAMETER).
IF cParam <> "" THEN DO:
    iIdx = 1.
    DO WHILE iIdx <= NUM-ENTRIES(cParam, " "):
        cTok = ENTRY(iIdx, cParam, " ").
        IF cTok = "--iterations" AND iIdx < NUM-ENTRIES(cParam, " ") THEN DO:
            iIters = INTEGER(ENTRY(iIdx + 1, cParam, " ")) NO-ERROR.
            IF ERROR-STATUS:ERROR OR iIters < 1 THEN iIters = 1.
            iIdx = iIdx + 2.
        END.
        ELSE IF NOT lSawLimit AND cTok <> "" THEN DO:
            iLimit = INTEGER(cTok) NO-ERROR.
            IF NOT ERROR-STATUS:ERROR THEN lSawLimit = TRUE.
            iIdx = iIdx + 1.
        END.
        ELSE iIdx = iIdx + 1.
    END.
END.

RUN code.p PERSISTENT SET hCode.
DO iIdx = 1 TO iIters:
    RUN sievePrimes IN hCode (INPUT iLimit, OUTPUT iCount, OUTPUT iLastPrime, OUTPUT iSum).
END.
DELETE PROCEDURE hCode.

PUT UNFORMATTED STRING(iCount) + " " + STRING(iLastPrime) + " " + STRING(iSum) SKIP.
QUIT.
