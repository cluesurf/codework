/* NEXT skips the remainder of the current iteration and advances the loop */
FUNCTION sumPositive RETURNS INTEGER (INPUT items AS INTEGER EXTENT 5):
    DEFINE VARIABLE idx   AS INTEGER NO-UNDO.
    DEFINE VARIABLE total AS INTEGER INITIAL 0 NO-UNDO.

    DO idx = 1 TO 5:
        IF items[idx] < 0 THEN NEXT.
        total = total + items[idx].
    END.
    RETURN total.
END FUNCTION.

DEFINE VARIABLE sample AS INTEGER EXTENT 5 INITIAL [3, -1, 4, -2, 5] NO-UNDO.
PUT UNFORMATTED STRING(sumPositive(sample)) SKIP. /* 12 */
