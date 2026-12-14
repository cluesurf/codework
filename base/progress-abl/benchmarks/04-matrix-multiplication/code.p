/* Dense i-k-j matrix multiplication in Progress ABL */
PROCEDURE multiplyMatrices:
    DEFINE INPUT  PARAMETER piN     AS INTEGER        NO-UNDO.
    DEFINE INPUT  PARAMETER pdA     AS DECIMAL EXTENT NO-UNDO.
    DEFINE INPUT  PARAMETER pdB     AS DECIMAL EXTENT NO-UNDO.
    DEFINE OUTPUT PARAMETER pdTrace AS DECIMAL        NO-UNDO.
    DEFINE OUTPUT PARAMETER pdSum   AS DECIMAL        NO-UNDO.
    DEFINE OUTPUT PARAMETER pdC00   AS DECIMAL        NO-UNDO.
    DEFINE OUTPUT PARAMETER pdCmid  AS DECIMAL        NO-UNDO.
    DEFINE OUTPUT PARAMETER pdCnn   AS DECIMAL        NO-UNDO.

    DEFINE VARIABLE dC     AS DECIMAL EXTENT NO-UNDO.
    DEFINE VARIABLE iTotal AS INTEGER        NO-UNDO.
    DEFINE VARIABLE iI     AS INTEGER        NO-UNDO.
    DEFINE VARIABLE iJ     AS INTEGER        NO-UNDO.
    DEFINE VARIABLE iK     AS INTEGER        NO-UNDO.
    DEFINE VARIABLE iRowI  AS INTEGER        NO-UNDO.
    DEFINE VARIABLE iRowK  AS INTEGER        NO-UNDO.
    DEFINE VARIABLE iMid   AS INTEGER        NO-UNDO.
    DEFINE VARIABLE dAik   AS DECIMAL        NO-UNDO.

    iTotal = piN * piN.
    EXTENT(dC) = iTotal.
    DO iI = 1 TO iTotal:
        dC[iI] = 0.
    END.

    DO iI = 0 TO piN - 1:
        iRowI = iI * piN.
        DO iK = 0 TO piN - 1:
            dAik  = pdA[iRowI + iK + 1].
            iRowK = iK * piN.
            DO iJ = 0 TO piN - 1:
                dC[iRowI + iJ + 1] = dC[iRowI + iJ + 1] + dAik * pdB[iRowK + iJ + 1].
            END.
        END.
    END.

    ASSIGN
        pdTrace = 0
        pdSum   = 0.

    DO iI = 0 TO piN - 1:
        pdTrace = pdTrace + dC[iI * piN + iI + 1].
        iRowI   = iI * piN.
        DO iJ = 0 TO piN - 1:
            pdSum = pdSum + dC[iRowI + iJ + 1].
        END.
    END.

    iMid   = TRUNCATE(piN / 2, 0).
    pdC00  = dC[1].
    pdCmid = dC[iMid * piN + iMid + 1].
    pdCnn  = dC[iTotal].
END PROCEDURE.
