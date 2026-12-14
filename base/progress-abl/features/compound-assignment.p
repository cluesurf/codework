/* Compound assignment (+=) evaluates the target array index expression once */
DEFINE VARIABLE callCounter AS INTEGER INITIAL 0 NO-UNDO.

FUNCTION getIndex RETURNS INTEGER ():
    callCounter = callCounter + 1.
    RETURN 2.
END FUNCTION.

PROCEDURE bumpSlot:
    DEFINE INPUT-OUTPUT PARAMETER counts AS INTEGER EXTENT 2 NO-UNDO.
    counts[getIndex()] += 5.
END PROCEDURE.

DEFINE VARIABLE counts AS INTEGER EXTENT 2 INITIAL [10, 20] NO-UNDO.
RUN bumpSlot (INPUT-OUTPUT counts).
PUT UNFORMATTED STRING(counts[1]) "," STRING(counts[2]) " calls=" STRING(callCounter) SKIP.
