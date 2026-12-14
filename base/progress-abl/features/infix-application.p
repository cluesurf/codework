/* Built-in keyword operators like MODULO apply in infix position in Progress ABL */
FUNCTION divides RETURNS LOGICAL (INPUT divisor AS INTEGER, INPUT dividend AS INTEGER):
    RETURN (dividend MODULO divisor) = 0.
END FUNCTION.

DEFINE VARIABLE firstCheck  AS LOGICAL NO-UNDO.
DEFINE VARIABLE secondCheck AS LOGICAL NO-UNDO.
DEFINE VARIABLE directInfix AS LOGICAL NO-UNDO.

firstCheck  = divides(3, 12).
secondCheck = divides(5, 12).
directInfix = (12 MODULO 3) = 0.

PUT UNFORMATTED STRING(firstCheck) " " STRING(secondCheck) " " STRING(directInfix) SKIP.
