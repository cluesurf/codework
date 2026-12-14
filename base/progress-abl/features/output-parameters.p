/* Functions and procedures support explicit OUTPUT parameters alongside return values */
FUNCTION tryParsePort RETURNS LOGICAL
    (INPUT textVal AS CHARACTER, OUTPUT port AS INTEGER):
    port = INTEGER(textVal) NO-ERROR.
    IF ERROR-STATUS:ERROR OR port = ? THEN DO:
        port = 0.
        RETURN FALSE.
    END.
    RETURN TRUE.
END FUNCTION.

DEFINE VARIABLE parsedPort AS INTEGER NO-UNDO.
DEFINE VARIABLE okFirst    AS LOGICAL NO-UNDO.
DEFINE VARIABLE okSecond   AS LOGICAL NO-UNDO.

okFirst = tryParsePort("8080", OUTPUT parsedPort).
PUT UNFORMATTED STRING(okFirst) " " STRING(parsedPort) SKIP.  /* yes 8080 */
okSecond = tryParsePort("abc", OUTPUT parsedPort).
PUT UNFORMATTED STRING(okSecond) " " STRING(parsedPort) SKIP. /* no 0 */
