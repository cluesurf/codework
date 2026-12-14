/* DO WHILE checks its guard before entering the loop body */
FUNCTION halvings RETURNS INTEGER (INPUT valueIn AS INTEGER):
    DEFINE VARIABLE steps AS INTEGER INITIAL 0 NO-UNDO.

    DO WHILE valueIn > 1:
        valueIn = INTEGER(TRUNCATE(valueIn / 2, 0)).
        steps = steps + 1.
    END.
    RETURN steps.
END FUNCTION.

PUT UNFORMATTED STRING(halvings(16)) SKIP. /* 4 */
PUT UNFORMATTED STRING(halvings(1)) SKIP.  /* 0 */
