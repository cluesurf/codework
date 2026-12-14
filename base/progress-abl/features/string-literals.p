/* Tilde (~) is the escape character inside Progress ABL string literals */
DEFINE VARIABLE greeting AS CHARACTER NO-UNDO.

greeting = "Hello, ~"world~"~n".

PUT UNFORMATTED greeting.
PUT UNFORMATTED "length=" STRING(LENGTH(greeting)) SKIP. /* 15 */
