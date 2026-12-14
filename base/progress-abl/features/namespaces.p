/* Package-qualified class names isolate identical method names across namespaces */
CLASS csv.Formatter:
    METHOD PUBLIC STATIC CHARACTER FormatRow (INPUT items AS CHARACTER EXTENT 2):
        RETURN items[1] + "," + items[2].
    END METHOD.
END CLASS.

CLASS tsv.Formatter:
    METHOD PUBLIC STATIC CHARACTER FormatRow (INPUT items AS CHARACTER EXTENT 2):
        RETURN items[1] + CHR(9) + items[2].
    END METHOD.
END CLASS.

DEFINE VARIABLE cols AS CHARACTER EXTENT 2 INITIAL ["a", "b"] NO-UNDO.
PUT UNFORMATTED csv.Formatter:FormatRow(cols) SKIP. /* a,b */
PUT UNFORMATTED tsv.Formatter:FormatRow(cols) SKIP. /* a<tab>b */
