/* OpenEdge ABL Language Server (Riverside Software abl-language-server) indexes
   typed signatures for LSP hover and go-to-definition across procedures and classes */
FUNCTION greet RETURNS CHARACTER (INPUT personName AS CHARACTER):
    RETURN "Hello, " + personName + "!".
END FUNCTION.

DEFINE VARIABLE greeting AS CHARACTER NO-UNDO.

/* Hovering over greet reports: FUNCTION greet RETURNS CHARACTER (INPUT personName AS CHARACTER) */
greeting = greet("Ada").
PUT UNFORMATTED greeting SKIP.
