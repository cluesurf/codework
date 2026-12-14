/* Parameter and return types are declared statically and checked at compile time */
FUNCTION lineTotal RETURNS INTEGER
    (INPUT unitPrice AS INTEGER, INPUT quantity AS INTEGER):
    RETURN unitPrice * quantity.
END FUNCTION.

DEFINE VARIABLE total AS INTEGER NO-UNDO.

total = lineTotal(15, 3).
PUT UNFORMATTED STRING(total) SKIP. /* 45 */
