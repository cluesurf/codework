/* EXTERNAL procedures bind directly to native C shared library symbols */
PROCEDURE abs EXTERNAL "libc.so.6" CDECL:
    DEFINE INPUT  PARAMETER valueIn AS LONG.
    DEFINE RETURN PARAMETER resVal  AS LONG.
END PROCEDURE.

DEFINE VARIABLE firstAbs  AS INTEGER NO-UNDO.
DEFINE VARIABLE secondAbs AS INTEGER NO-UNDO.

RUN abs (INPUT -42, OUTPUT firstAbs).
RUN abs (INPUT 17,  OUTPUT secondAbs).

PUT UNFORMATTED STRING(firstAbs) " " STRING(secondAbs) SKIP. /* 42 17 */
