/* Internal functions resolve enclosing procedure-level variables rather than caller locals */
DEFINE VARIABLE baseVal AS INTEGER INITIAL 10 NO-UNDO.

FUNCTION addBase RETURNS INTEGER (INPUT delta AS INTEGER):
    RETURN delta + baseVal.
END FUNCTION.

PROCEDURE runCaller:
    DEFINE VARIABLE baseVal AS INTEGER INITIAL 100 NO-UNDO.
    PUT UNFORMATTED STRING(addBase(5)) SKIP. /* 15, using outer baseVal = 10 */
END PROCEDURE.

RUN runCaller.
