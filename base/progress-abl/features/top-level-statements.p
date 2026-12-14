/* A Progress ABL .p file executes top-level statements directly without a main wrapper */
DEFINE VARIABLE total AS INTEGER NO-UNDO.

total = 6 * 7.
PUT UNFORMATTED STRING(total) SKIP. /* 42 */
