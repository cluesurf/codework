/* Progress ABL DECIMAL performs exact base-10 arithmetic without binary float drift */
DEFINE VARIABLE leftVal  AS DECIMAL INITIAL 0.1   NO-UNDO.
DEFINE VARIABLE rightVal AS DECIMAL INITIAL 0.2   NO-UNDO.
DEFINE VARIABLE price    AS DECIMAL INITIAL 19.99 NO-UNDO.
DEFINE VARIABLE exactSum AS LOGICAL NO-UNDO.
DEFINE VARIABLE total    AS DECIMAL NO-UNDO.

exactSum = (leftVal + rightVal) = 0.3.
total    = price * 3.

PUT UNFORMATTED "exact=" STRING(exactSum) " total=" STRING(total) SKIP. /* yes, 59.97 */
