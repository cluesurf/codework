/* Structured error handling throws and catches Progress.Lang.Error instances */
BLOCK-LEVEL ON ERROR UNDO, THROW.

FUNCTION parsePositive RETURNS INTEGER (INPUT textVal AS CHARACTER):
    DEFINE VARIABLE parsed AS INTEGER NO-UNDO.

    parsed = INTEGER(textVal).
    IF parsed = ? OR parsed <= 0 THEN
        UNDO, THROW NEW Progress.Lang.AppError("Expected positive integer", 1).
    RETURN parsed.
END FUNCTION.

FUNCTION safePositive RETURNS INTEGER (INPUT textVal AS CHARACTER):
    RETURN parsePositive(textVal).
    CATCH err AS Progress.Lang.Error:
        RETURN 0.
    END CATCH.
END FUNCTION.

PUT UNFORMATTED STRING(safePositive("12")) " " STRING(safePositive("-4")) SKIP. /* 12 0 */
