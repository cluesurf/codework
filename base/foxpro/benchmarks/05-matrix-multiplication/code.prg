* Dense IEEE-754 double i-k-j matrix multiplication in Visual FoxPro
FUNCTION FormatFixed6(tnVal)
    LOCAL lnClean, lcText
    lnClean = IIF(ABS(tnVal) < 0.000000000001, 0.0, tnVal)
    lcText = ALLTRIM(STR(lnClean, 24, 6))
    IF lcText == "-0.000000"
        RETURN "0.000000"
    ENDIF
    RETURN lcText
ENDFUNC

FUNCTION ParseMatrixTokens(tcRaw)
    LOCAL loToks, lnLen, lnI, lnCh, lcCur
    loToks = CREATEOBJECT("Collection")
    lnLen = LEN(tcRaw)
    lcCur = ""
    FOR lnI = 1 TO lnLen + 1
        lnCh = IIF(lnI <= lnLen, ASC(SUBSTR(tcRaw, lnI, 1)), 32)
        IF lnCh == 32 .OR. lnCh == 9 .OR. lnCh == 10 .OR. lnCh == 13
            IF !EMPTY(lcCur)
                loToks.Add(lcCur)
                lcCur = ""
            ENDIF
        ELSE
            lcCur = lcCur + CHR(lnCh)
        ENDIF
    ENDFOR
    RETURN loToks
ENDFUNC

FUNCTION MultiplyMatrices(toToks)
    LOCAL lnSize, lnTotal, lnI, lnJ, lnK, lnRowI, lnRowK, lnMid
    LOCAL lnAik, lnTrace, lnSum
    lnSize = INT(VAL(toToks.Item(1)))
    lnTotal = lnSize * lnSize

    LOCAL ARRAY laMatA[lnTotal]
    LOCAL ARRAY laMatB[lnTotal]
    LOCAL ARRAY laMatC[lnTotal]

    FOR lnI = 1 TO lnTotal
        laMatA[lnI] = VAL(toToks.Item(1 + lnI))
        laMatB[lnI] = VAL(toToks.Item(1 + lnTotal + lnI))
        laMatC[lnI] = 0.0
    ENDFOR

    FOR lnI = 0 TO lnSize - 1
        lnRowI = lnI * lnSize
        FOR lnK = 0 TO lnSize - 1
            lnAik = laMatA[lnRowI + lnK + 1]
            lnRowK = lnK * lnSize
            FOR lnJ = 0 TO lnSize - 1
                laMatC[lnRowI + lnJ + 1] = laMatC[lnRowI + lnJ + 1] + lnAik * laMatB[lnRowK + lnJ + 1]
            ENDFOR
        ENDFOR
    ENDFOR

    lnTrace = 0.0
    lnSum = 0.0
    FOR lnI = 0 TO lnSize - 1
        lnTrace = lnTrace + laMatC[lnI * lnSize + lnI + 1]
    ENDFOR
    FOR lnI = 1 TO lnTotal
        lnSum = lnSum + laMatC[lnI]
    ENDFOR

    lnMid = INT(lnSize / 2)
    RETURN "size " + ALLTRIM(STR(lnSize, 12, 0)) + CHR(10) + ;
        "trace " + FormatFixed6(lnTrace) + CHR(10) + ;
        "sum " + FormatFixed6(lnSum) + CHR(10) + ;
        "corners " + FormatFixed6(laMatC[1]) + " " + ;
        FormatFixed6(laMatC[lnMid * lnSize + lnMid + 1]) + " " + ;
        FormatFixed6(laMatC[lnTotal])
ENDFUNC
