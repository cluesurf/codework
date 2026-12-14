/* INPUT-OUTPUT parameters propagate mutations back to the caller's variables */
PROCEDURE swapValues:
    DEFINE INPUT-OUTPUT PARAMETER leftVal  AS INTEGER NO-UNDO.
    DEFINE INPUT-OUTPUT PARAMETER rightVal AS INTEGER NO-UNDO.
    DEFINE VARIABLE tempVal AS INTEGER NO-UNDO.

    tempVal  = leftVal.
    leftVal  = rightVal.
    rightVal = tempVal.
END PROCEDURE.

DEFINE VARIABLE alpha AS INTEGER INITIAL 10 NO-UNDO.
DEFINE VARIABLE beta  AS INTEGER INITIAL 25 NO-UNDO.

RUN swapValues (INPUT-OUTPUT alpha, INPUT-OUTPUT beta).
PUT UNFORMATTED "alpha=" STRING(alpha) " beta=" STRING(beta) SKIP. /* 25, 10 */
