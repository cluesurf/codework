/* Harness for Progress ABL word frequency */
DEFINE VARIABLE hCode      AS HANDLE    NO-UNDO.
DEFINE VARIABLE cParam     AS CHARACTER NO-UNDO.
DEFINE VARIABLE cPath      AS CHARACTER NO-UNDO INITIAL "".
DEFINE VARIABLE iTopN      AS INTEGER   NO-UNDO INITIAL 10.
DEFINE VARIABLE iIters     AS INTEGER   NO-UNDO INITIAL 1.
DEFINE VARIABLE iPosArg    AS INTEGER   NO-UNDO INITIAL 0.
DEFINE VARIABLE iIdx       AS INTEGER   NO-UNDO.
DEFINE VARIABLE cTok       AS CHARACTER NO-UNDO.
DEFINE VARIABLE lcContent  AS LONGCHAR  NO-UNDO.
DEFINE VARIABLE lcTopLines AS LONGCHAR  NO-UNDO.
DEFINE VARIABLE iTotal     AS INT64     NO-UNDO.
DEFINE VARIABLE iUnique    AS INTEGER   NO-UNDO.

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
        ELSE IF cTok <> "" THEN DO:
            iPosArg = iPosArg + 1.
            IF iPosArg = 1 THEN cPath = cTok.
            ELSE IF iPosArg = 2 THEN iTopN = INTEGER(cTok) NO-ERROR.
            iIdx = iIdx + 1.
        END.
        ELSE iIdx = iIdx + 1.
    END.
END.

COPY-LOB FROM FILE cPath TO lcContent NO-ERROR.
IF ERROR-STATUS:ERROR THEN lcContent = "".

RUN code.p PERSISTENT SET hCode.
DO iIdx = 1 TO iIters:
    RUN countWords IN hCode (INPUT lcContent, INPUT iTopN, OUTPUT lcTopLines, OUTPUT iTotal, OUTPUT iUnique).
END.
DELETE PROCEDURE hCode.

IF LENGTH(lcTopLines) > 0 THEN
    PUT UNFORMATTED STRING(lcTopLines).
PUT UNFORMATTED "total " + STRING(iTotal) + " unique " + STRING(iUnique) SKIP.
QUIT.
