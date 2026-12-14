/* Variables declared without NO-UNDO participate in automatic block UNDO rollback */
FUNCTION runSpeculativeUpdate RETURNS INTEGER (INPUT allowCommit AS LOGICAL):
    DEFINE VARIABLE total AS INTEGER INITIAL 10. /* undoable variable */

    specBlock:
    DO ON ERROR UNDO specBlock, LEAVE specBlock:
        total = total + 5.
        IF NOT allowCommit THEN
            UNDO specBlock, LEAVE specBlock.
    END.
    RETURN total.
END FUNCTION.

PUT UNFORMATTED STRING(runSpeculativeUpdate(FALSE)) SKIP. /* 10 */
PUT UNFORMATTED STRING(runSpeculativeUpdate(TRUE)) SKIP.  /* 15 */
