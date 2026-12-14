* Harness for FoxPro matrix multiplication
LPARAMETERS tcP1, tcP2, tcP3, tcP4
SET TALK OFF
SET SAFETY OFF
SET EXACT ON
SET PROCEDURE TO (ADDBS(JUSTPATH(SYS(16, 0))) + "code.prg") ADDITIVE

LOCAL ARRAY laArgs[4]
LOCAL lnArgs, lcPath, lnIters, lnIdx, lcRaw, loToks, lcOut
laArgs[1] = tcP1
laArgs[2] = tcP2
laArgs[3] = tcP3
laArgs[4] = tcP4
lnArgs = MIN(PCOUNT(), 4)
lcPath = ""
lnIters = 1
lnIdx = 1

DO WHILE lnIdx <= lnArgs
    IF VARTYPE(laArgs[lnIdx]) == "C" .AND. laArgs[lnIdx] == "--iterations" .AND. lnIdx < lnArgs
        lnIters = MAX(1, INT(VAL(TRANSFORM(laArgs[lnIdx + 1]))))
        lnIdx = lnIdx + 2
    ELSEIF EMPTY(lcPath)
        lcPath = TRANSFORM(laArgs[lnIdx])
        lnIdx = lnIdx + 1
    ELSE
        lnIdx = lnIdx + 1
    ENDIF
ENDDO

lcRaw = FILETOSTR(lcPath)
loToks = ParseMatrixTokens(lcRaw)
lcOut = ""
FOR lnIdx = 1 TO lnIters
    lcOut = MultiplyMatrices(loToks)
ENDFOR

? lcOut
RETURN
