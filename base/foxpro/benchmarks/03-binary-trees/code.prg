* Binary trees benchmark using DEFINE CLASS objects in Visual FoxPro
DEFINE CLASS TreeNode AS Custom
    oLeft = .NULL.
    oRight = .NULL.

    FUNCTION Init(toLeft, toRight)
        THIS.oLeft = toLeft
        THIS.oRight = toRight
    ENDFUNC
ENDDEFINE

FUNCTION MakeTree(tnDepth)
    IF tnDepth <= 0
        RETURN CREATEOBJECT("TreeNode", .NULL., .NULL.)
    ENDIF
    RETURN CREATEOBJECT("TreeNode", MakeTree(tnDepth - 1), MakeTree(tnDepth - 1))
ENDFUNC

FUNCTION CheckTree(toNode)
    IF ISNULL(toNode.oLeft)
        RETURN 1
    ENDIF
    RETURN 1 + CheckTree(toNode.oLeft) + CheckTree(toNode.oRight)
ENDFUNC

FUNCTION Pow2(tnExp)
    LOCAL lnRes, lnI
    lnRes = 1
    FOR lnI = 1 TO tnExp
        lnRes = lnRes * 2
    ENDFOR
    RETURN lnRes
ENDFUNC

FUNCTION RunBinaryTrees(tnMaxDepth)
    LOCAL lnMinDepth, lnEffMax, lnStretchDepth, lcTab, lcOut
    LOCAL loStretch, loLongLived, lnDepth, lnCount, lnTotal, lnI
    lnMinDepth = 4
    lnEffMax = MAX(lnMinDepth + 2, tnMaxDepth)
    lnStretchDepth = lnEffMax + 1
    lcTab = CHR(9)

    loStretch = MakeTree(lnStretchDepth)
    lcOut = "stretch tree of depth " + ALLTRIM(STR(lnStretchDepth, 12, 0)) + lcTab + " check: " + ALLTRIM(STR(CheckTree(loStretch), 20, 0)) + CHR(10)
    loStretch = .NULL.

    loLongLived = MakeTree(lnEffMax)
    FOR lnDepth = lnMinDepth TO lnEffMax STEP 2
        lnCount = Pow2(lnEffMax - lnDepth + lnMinDepth)
        lnTotal = 0
        FOR lnI = 1 TO lnCount
            lnTotal = lnTotal + CheckTree(MakeTree(lnDepth))
        ENDFOR
        lcOut = lcOut + ALLTRIM(STR(lnCount, 12, 0)) + lcTab + " trees of depth " + ALLTRIM(STR(lnDepth, 12, 0)) + lcTab + " check: " + ALLTRIM(STR(lnTotal, 20, 0)) + CHR(10)
    ENDFOR

    lcOut = lcOut + "long lived tree of depth " + ALLTRIM(STR(lnEffMax, 12, 0)) + lcTab + " check: " + ALLTRIM(STR(CheckTree(loLongLived), 20, 0))
    loLongLived = .NULL.
    RETURN lcOut
ENDFUNC
