* Harness for FoxPro hello world
LPARAMETERS tcP1, tcP2, tcP3, tcP4
SET TALK OFF
SET SAFETY OFF
SET EXACT ON
SET PROCEDURE TO (ADDBS(JUSTPATH(SYS(16, 0))) + "code.prg") ADDITIVE

LOCAL ARRAY laArgs[4]
LOCAL lnArgs, lnIters, lnIdx, lcMsg
laArgs[1] = tcP1
laArgs[2] = tcP2
laArgs[3] = tcP3
laArgs[4] = tcP4
lnArgs = MIN(PCOUNT(), 4)
lnIters = 1
lnIdx = 1

DO WHILE lnIdx <= lnArgs
    IF VARTYPE(laArgs[lnIdx]) == "C" .AND. laArgs[lnIdx] == "--iterations" .AND. lnIdx < lnArgs
        lnIters = MAX(1, INT(VAL(TRANSFORM(laArgs[lnIdx + 1]))))
        lnIdx = lnIdx + 2
    ELSE
        lnIdx = lnIdx + 1
    ENDIF
ENDDO

lcMsg = ""
FOR lnIdx = 1 TO lnIters
    lcMsg = Greet()
ENDFOR

? lcMsg
RETURN
