/* Harness for Progress ABL matrix multiplication */
DEFINE VARIABLE hCode   AS HANDLE         NO-UNDO.
DEFINE VARIABLE cParam  AS CHARACTER      NO-UNDO.
DEFINE VARIABLE cPath   AS CHARACTER      NO-UNDO INITIAL "".
DEFINE VARIABLE iIters  AS INTEGER        NO-UNDO INITIAL 1.
DEFINE VARIABLE iIdx    AS INTEGER        NO-UNDO.
DEFINE VARIABLE cTok    AS CHARACTER      NO-UNDO.
DEFINE VARIABLE lcRaw   AS LONGCHAR       NO-UNDO.
DEFINE VARIABLE cNorm   AS LONGCHAR       NO-UNDO.
DEFINE VARIABLE iN      AS INTEGER        NO-UNDO.
DEFINE VARIABLE iTotal  AS INTEGER        NO-UNDO.
DEFINE VARIABLE dA      AS DECIMAL EXTENT NO-UNDO.
DEFINE VARIABLE dB      AS DECIMAL EXTENT NO-UNDO.
DEFINE VARIABLE dTrace  AS DECIMAL        NO-UNDO.
DEFINE VARIABLE dSum    AS DECIMAL        NO-UNDO.
DEFINE VARIABLE dC00    AS DECIMAL        NO-UNDO.
DEFINE VARIABLE dCmid   AS DECIMAL        NO-UNDO.
DEFINE VARIABLE dCnn    AS DECIMAL        NO-UNDO.

FUNCTION fmt6 RETURNS CHARACTER (INPUT pdVal AS DECIMAL):
    RETURN TRIM(STRING(ROUND(pdVal, 6), "->>>>>>>>>>>>>>>9.999999")).
END FUNCTION.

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
        ELSE IF cPath = "" AND cTok <> "" THEN DO:
            cPath = cTok.
            iIdx = iIdx + 1.
        END.
        ELSE iIdx = iIdx + 1.
    END.
END.

COPY-LOB FROM FILE cPath TO lcRaw.
cNorm = REPLACE(REPLACE(REPLACE(lcRaw, CHR(13), " "), CHR(10), " "), CHR(9), " ").
DO WHILE INDEX(cNorm, "  ") > 0:
    cNorm = REPLACE(cNorm, "  ", " ").
END.
cNorm = TRIM(cNorm).

iN = INTEGER(ENTRY(1, cNorm, " ")).
iTotal = iN * iN.
EXTENT(dA) = iTotal.
EXTENT(dB) = iTotal.
DO iIdx = 1 TO iTotal:
    dA[iIdx] = DECIMAL(ENTRY(1 + iIdx, cNorm, " ")).
END.
DO iIdx = 1 TO iTotal:
    dB[iIdx] = DECIMAL(ENTRY(1 + iTotal + iIdx, cNorm, " ")).
END.

RUN code.p PERSISTENT SET hCode.
DO iIdx = 1 TO iIters:
    RUN multiplyMatrices IN hCode (
        INPUT iN, INPUT dA, INPUT dB,
        OUTPUT dTrace, OUTPUT dSum, OUTPUT dC00, OUTPUT dCmid, OUTPUT dCnn
    ).
END.
DELETE PROCEDURE hCode.

PUT UNFORMATTED "size " + STRING(iN) SKIP.
PUT UNFORMATTED "trace " + fmt6(dTrace) SKIP.
PUT UNFORMATTED "sum " + fmt6(dSum) SKIP.
PUT UNFORMATTED "corners " + fmt6(dC00) + " " + fmt6(dCmid) + " " + fmt6(dCnn) SKIP.
QUIT.
