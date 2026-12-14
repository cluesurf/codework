* Sieve of Eratosthenes in Visual FoxPro
FUNCTION SievePrimes(tnLimit)
    LOCAL lnP, lnM, lnI
    LOCAL lnCount, lnLast, lnSum
    IF tnLimit < 2
        RETURN "0 0 0"
    ENDIF

    LOCAL ARRAY laPrime[tnLimit + 1]
    FOR lnI = 1 TO tnLimit + 1
        laPrime[lnI] = .T.
    ENDFOR
    laPrime[1] = .F.
    laPrime[2] = .F.

    lnP = 2
    DO WHILE lnP * lnP <= tnLimit
        IF laPrime[lnP + 1]
            lnM = lnP * lnP
            DO WHILE lnM <= tnLimit
                laPrime[lnM + 1] = .F.
                lnM = lnM + lnP
            ENDDO
        ENDIF
        lnP = lnP + 1
    ENDDO

    lnCount = 0
    lnLast = 0
    lnSum = 0
    FOR lnI = 2 TO tnLimit
        IF laPrime[lnI + 1]
            lnCount = lnCount + 1
            lnLast = lnI
            lnSum = lnSum + lnI
        ENDIF
    ENDFOR

    RETURN ALLTRIM(STR(lnCount, 20, 0)) + " " + ALLTRIM(STR(lnLast, 20, 0)) + " " + ALLTRIM(STR(lnSum, 20, 0))
ENDFUNC
