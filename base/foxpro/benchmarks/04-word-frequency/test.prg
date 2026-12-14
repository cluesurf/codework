* Harness for FoxPro word frequency
LPARAMETERS tcP1, tcP2, tcP3, tcP4
SET TALK OFF
SET SAFETY OFF
SET EXACT ON
SET COLLATE TO "MACHINE"
SET PROCEDURE TO (ADDBS(JUSTPATH(SYS(16, 0))) + "code.prg") ADDITIVE

LOCAL ARRAY laArgs[4]
LOCAL lnArgs, lcPath, lnTopN, lnIters, lnPos, lnIdx, lcContent, lcOut
laArgs[1] = tcP1
laArgs[2] = tcP2
laArgs[3] = tcP3
laArgs[4] = tcP4
lnArgs = MIN(PCOUNT(), 4)
lcPath = ""
lnTopN = 10
lnIters = 1
lnPos = 0
lnIdx = 1

DO WHILE lnIdx <= lnArgs
    IF VARTYPE(laArgs[lnIdx]) == "C" .AND. laArgs[lnIdx] == "--iterations" .AND. lnIdx < lnArgs
        lnIters = MAX(1, INT(VAL(TRANSFORM(laArgs[lnIdx + 1]))))
        lnIdx = lnIdx + 2
    ELSE
        lnPos = lnPos + 1
        IF lnPos == 1
            lcPath = TRANSFORM(laArgs[lnIdx])
        ELSEIF lnPos == 2
            lnTopN = INT(VAL(TRANSFORM(laArgs[lnIdx])))
        ENDIF
        lnIdx = lnIdx + 1
    ENDIF
ENDDO

lcContent = IIF(EMPTY(lcPath), "", FILETOSTR(lcPath))
lcOut = ""
FOR lnIdx = 1 TO lnIters
    lcOut = CountWords(lcContent, lnTopN)
ENDFOR

? lcOut
RETURN
