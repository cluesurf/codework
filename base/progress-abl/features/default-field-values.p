/* TEMP-TABLE fields carry INITIAL defaults automatically applied on CREATE */
DEFINE TEMP-TABLE ttServerOptions NO-UNDO
    FIELD host AS CHARACTER INITIAL "localhost"
    FIELD port AS INTEGER   INITIAL 8080
    FIELD tls  AS LOGICAL   INITIAL FALSE.

CREATE ttServerOptions.
ttServerOptions.port = 9000.

PUT UNFORMATTED
    ttServerOptions.host ":" STRING(ttServerOptions.port)
    " tls=" STRING(ttServerOptions.tls) SKIP. /* localhost:9000 tls=no */
