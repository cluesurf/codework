/* Labeled LEAVE exits an enclosing outer loop directly in a single step */
DEFINE VARIABLE grid     AS INTEGER EXTENT 6 INITIAL [1, 2, 3, 4, 5, 6] NO-UNDO.
DEFINE VARIABLE target   AS INTEGER INITIAL 5  NO-UNDO.
DEFINE VARIABLE foundRow AS INTEGER INITIAL -1 NO-UNDO.
DEFINE VARIABLE foundCol AS INTEGER INITIAL -1 NO-UNDO.
DEFINE VARIABLE rowIdx   AS INTEGER NO-UNDO.
DEFINE VARIABLE colIdx   AS INTEGER NO-UNDO.

outerLoop:
DO rowIdx = 1 TO 2:
    DO colIdx = 1 TO 3:
        IF grid[(rowIdx - 1) * 3 + colIdx] = target THEN DO:
            foundRow = rowIdx - 1.
            foundCol = colIdx - 1.
            LEAVE outerLoop.
        END.
    END.
END.

PUT UNFORMATTED "(" STRING(foundRow) ", " STRING(foundCol) ")" SKIP. /* (1, 1) */
