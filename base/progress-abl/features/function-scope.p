/* DEFINE VARIABLE declarations inside nested blocks are scoped to the enclosing function */
FUNCTION pickLabel RETURNS CHARACTER (INPUT flag AS LOGICAL):
    IF flag THEN DO:
        DEFINE VARIABLE labelText AS CHARACTER NO-UNDO.
        labelText = "ready".
    END.
    RETURN labelText.
END FUNCTION.

PUT UNFORMATTED "[" pickLabel(TRUE) "]" SKIP.  /* [ready] */
PUT UNFORMATTED "[" pickLabel(FALSE) "]" SKIP. /* [] */
