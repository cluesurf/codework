/* Counted DO loops iterate inclusively from start to end with an explicit BY step */
FUNCTION sumSquares RETURNS INTEGER (INPUT startVal AS INTEGER, INPUT endVal AS INTEGER):
    DEFINE VARIABLE idx   AS INTEGER NO-UNDO.
    DEFINE VARIABLE total AS INTEGER INITIAL 0 NO-UNDO.

    DO idx = startVal TO endVal BY 1:
        total = total + (idx * idx).
    END.
    RETURN total.
END FUNCTION.

PUT UNFORMATTED STRING(sumSquares(1, 5)) SKIP. /* 55 */
PUT UNFORMATTED STRING(sumSquares(1, 3)) SKIP. /* 14 */
