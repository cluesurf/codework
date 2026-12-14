/* The + operator joins CHARACTER and LONGCHAR values directly */
DEFINE VARIABLE firstName  AS CHARACTER INITIAL "Ada"      NO-UNDO.
DEFINE VARIABLE lastName   AS CHARACTER INITIAL "Lovelace" NO-UNDO.
DEFINE VARIABLE fullName   AS CHARACTER NO-UNDO.
DEFINE VARIABLE versionTag AS CHARACTER NO-UNDO.

fullName   = firstName + " " + lastName.
versionTag = "v" + "2".

PUT UNFORMATTED fullName SKIP.   /* Ada Lovelace */
PUT UNFORMATTED versionTag SKIP. /* v2 */
