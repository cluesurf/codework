* Word frequency counter using Rushmore-indexed cursor and embedded SQL in Visual FoxPro
FUNCTION CountWords(tcContent, tnTopN)
    LOCAL lnLen, lnI, lnByte, lcCur, lnTotal, lnUnique, lnLim, lcOut, lcKey
    SET COLLATE TO "MACHINE"
    CREATE CURSOR curWords (word C(64), qty I)
    INDEX ON word TAG idxWord

    lnLen = LEN(tcContent)
    lcCur = ""
    lnTotal = 0

    FOR lnI = 1 TO lnLen + 1
        lnByte = IIF(lnI <= lnLen, ASC(SUBSTR(tcContent, lnI, 1)), 0)
        IF lnByte >= 65 .AND. lnByte <= 90
            lcCur = lcCur + CHR(lnByte + 32)
        ELSEIF lnByte >= 97 .AND. lnByte <= 122
            lcCur = lcCur + CHR(lnByte)
        ELSEIF !EMPTY(lcCur)
            lnTotal = lnTotal + 1
            lcKey = PADR(lcCur, 64)
            IF SEEK(lcKey, "curWords", "idxWord")
                REPLACE qty WITH qty + 1 IN curWords
            ELSE
                INSERT INTO curWords (word, qty) VALUES (lcKey, 1)
            ENDIF
            lcCur = ""
        ENDIF
    ENDFOR

    SELECT word, qty FROM curWords ORDER BY qty DESC, word ASC INTO CURSOR curSorted
    lnUnique = RECCOUNT("curSorted")
    lnLim = MIN(MAX(0, tnTopN), lnUnique)
    lcOut = ""

    SELECT curSorted
    GO TOP
    lnI = 0
    SCAN WHILE lnI < lnLim
        lnI = lnI + 1
        lcOut = lcOut + ALLTRIM(curSorted.word) + " " + ALLTRIM(STR(curSorted.qty, 16, 0)) + CHR(10)
    ENDSCAN

    lcOut = lcOut + "total " + ALLTRIM(STR(lnTotal, 16, 0)) + " unique " + ALLTRIM(STR(lnUnique, 16, 0))
    USE IN SELECT("curSorted")
    USE IN SELECT("curWords")
    RETURN lcOut
ENDFUNC
