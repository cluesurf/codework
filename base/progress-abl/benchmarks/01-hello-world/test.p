/* Harness for Progress ABL hello world */
DEFINE VARIABLE hCode      AS HANDLE    NO-UNDO.
DEFINE VARIABLE cParam     AS CHARACTER NO-UNDO.
DEFINE VARIABLE cMessage   AS CHARACTER NO-UNDO.
DEFINE VARIABLE iIters     AS INTEGER   NO-UNDO INITIAL 1.
DEFINE VARIABLE iIdx       AS INTEGER   NO-UNDO.
DEFINE VARIABLE cTok       AS CHARACTER NO-UNDO.

cParam = TRIM(SESSION:PARAMETER).
IF cParam <> "" THEN DO:
    DO iIdx = 1 TO NUM-ENTRIES(cParam, " "):
        cTok = ENTRY(iIdx, cParam, " ").
        IF cTok = "--iterations" AND iIdx < NUM-ENTRIES(cParam, " ") THEN DO:
            iIters = INTEGER(ENTRY(iIdx + 1, cParam, " ")) NO-ERROR.
            IF ERROR-STATUS:ERROR OR iIters < 1 THEN iIters = 1.
        END.
    END.
END.

RUN code.p PERSISTENT SET hCode.
DO iIdx = 1 TO iIters:
    RUN helloWorld IN hCode (OUTPUT cMessage).
END.
DELETE PROCEDURE hCode.

PUT UNFORMATTED cMessage SKIP.
QUIT.
