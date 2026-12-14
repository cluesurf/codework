* Harness for FoxPro binary trees
LPARAMETERS tcP1, tcP2, tcP3, tcP4
SET TALK OFF
SET SAFETY OFF
SET EXACT ON
SET PROCEDURE TO (ADDBS(JUSTPATH(SYS(16, 0))) + "code.prg") ADDITIVE

LOCAL ARRAY laArgs[4]
LOCAL lnArgs, lnMaxDepth, lnIters, llSawDepth, lnIdx, lcOut
laArgs[1] = tcP1
laArgs[2] = tcP2
laArgs[3] = tcP3
laArgs[4] = tcP4
lnArgs = MIN(PCOUNT(), 4)
lnMaxDepth = 14
lnIters = 1
llSawDepth = .F.
lnIdx = 1

DO WHILE lnIdx <= lnArgs
    IF VARTYPE(laArgs[lnIdx]) == "C" .AND. laArgs[lnIdx] == "--iterations" .AND. lnIdx < lnArgs
        lnIters = MAX(1, INT(VAL(TRANSFORM(laArgs[lnIdx + 1]))))
        lnIdx = lnIdx + 2
    ELSEIF !llSawDepth
        lnMaxDepth = INT(VAL(TRANSFORM(laArgs[lnIdx])))
        llSawDepth = .T.
        lnIdx = lnIdx + 1
    ELSE
        lnIdx = lnIdx + 1
    ENDIF
ENDDO

lcOut = ""
FOR lnIdx = 1 TO lnIters
    lcOut = RunBinaryTrees(lnMaxDepth)
ENDFOR

? lcOut
RETURN
