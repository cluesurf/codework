/* Sieve of Eratosthenes in Progress ABL using dynamic EXTENT and INT64 */
PROCEDURE sievePrimes:
    DEFINE INPUT  PARAMETER piLimit     AS INTEGER NO-UNDO.
    DEFINE OUTPUT PARAMETER piCount     AS INT64   NO-UNDO.
    DEFINE OUTPUT PARAMETER piLastPrime AS INT64   NO-UNDO.
    DEFINE OUTPUT PARAMETER piSum       AS INT64   NO-UNDO.

    DEFINE VARIABLE lIsPrime AS LOGICAL EXTENT NO-UNDO.
    DEFINE VARIABLE iP       AS INT64          NO-UNDO.
    DEFINE VARIABLE iM       AS INT64          NO-UNDO.
    DEFINE VARIABLE iN       AS INTEGER        NO-UNDO.

    ASSIGN
        piCount     = 0
        piLastPrime = 0
        piSum       = 0.

    IF piLimit < 2 THEN RETURN.

    EXTENT(lIsPrime) = piLimit + 1.
    lIsPrime[1] = FALSE.
    lIsPrime[2] = FALSE.
    DO iN = 2 TO piLimit:
        lIsPrime[iN + 1] = TRUE.
    END.

    iP = 2.
    DO WHILE iP * iP <= piLimit:
        IF lIsPrime[INTEGER(iP) + 1] THEN DO:
            iM = iP * iP.
            DO WHILE iM <= piLimit:
                lIsPrime[INTEGER(iM) + 1] = FALSE.
                iM = iM + iP.
            END.
        END.
        iP = iP + 1.
    END.

    DO iN = 2 TO piLimit:
        IF lIsPrime[iN + 1] THEN DO:
            piCount     = piCount + 1.
            piLastPrime = iN.
            piSum       = piSum + iN.
        END.
    END.
END PROCEDURE.
