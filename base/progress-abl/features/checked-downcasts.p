/* TYPE-OF and CAST verify runtime types before narrowing a base object reference */
USING OpenEdge.Core.String.

FUNCTION stringLengthOrMinusOne RETURNS INTEGER (INPUT val AS Progress.Lang.Object):
    DEFINE VARIABLE textObj AS OpenEdge.Core.String NO-UNDO.

    IF TYPE-OF(val, OpenEdge.Core.String) THEN DO:
        textObj = CAST(val, OpenEdge.Core.String).
        RETURN LENGTH(textObj:Value).
    END.
    RETURN -1.
END FUNCTION.

PUT UNFORMATTED STRING(stringLengthOrMinusOne(NEW OpenEdge.Core.String("hello"))) SKIP. /* 5 */
PUT UNFORMATTED STRING(stringLengthOrMinusOne(NEW Progress.Lang.Object())) SKIP.        /* -1 */
