/* OOABL methods overload by parameter types and arity */
CLASS Describer:
    METHOD PUBLIC CHARACTER Describe (INPUT val AS INTEGER):
        RETURN "int: " + STRING(val).
    END METHOD.

    METHOD PUBLIC CHARACTER Describe (INPUT val AS CHARACTER):
        RETURN "text: " + val.
    END METHOD.

    METHOD PUBLIC CHARACTER Describe (INPUT firstVal AS INTEGER, INPUT secondVal AS INTEGER):
        RETURN "pair: " + STRING(firstVal + secondVal).
    END METHOD.
END CLASS.

DEFINE VARIABLE fmt AS Describer NO-UNDO.
fmt = NEW Describer().
PUT UNFORMATTED fmt:Describe(42) SKIP.    /* int: 42 */
PUT UNFORMATTED fmt:Describe("hi") SKIP.  /* text: hi */
PUT UNFORMATTED fmt:Describe(3, 4) SKIP.  /* pair: 7 */
