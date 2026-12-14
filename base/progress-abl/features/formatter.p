/* Canonical formatting applied by the OpenEdge ABL / abl-language-server formatter:
   uppercase ABL keywords, 4-space block indentation, and aligned parameter clauses */
FUNCTION greet RETURNS CHARACTER (INPUT personName AS CHARACTER):
    DEFINE VARIABLE messageText AS CHARACTER NO-UNDO.

    messageText = "Hello, " + personName + "!".
    RETURN messageText.
END FUNCTION.

PUT UNFORMATTED greet("Ada") SKIP.
