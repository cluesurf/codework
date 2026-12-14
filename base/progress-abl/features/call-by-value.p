/* INPUT parameters pass a copy so caller storage remains unchanged */
FUNCTION addTenLocally RETURNS INTEGER (INPUT amount AS INTEGER):
    amount = amount + 10.
    RETURN amount.
END FUNCTION.

DEFINE VARIABLE price   AS INTEGER INITIAL 50 NO-UNDO.
DEFINE VARIABLE updated AS INTEGER NO-UNDO.

updated = addTenLocally(price).
PUT UNFORMATTED "returned=" STRING(updated) " price=" STRING(price) SKIP. /* 60, 50 */
