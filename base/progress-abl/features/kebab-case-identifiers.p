/* Hyphens are legal identifier characters; spaces separate the minus operator */
FUNCTION compute-net-total RETURNS DECIMAL
    (INPUT gross-amount AS DECIMAL, INPUT discount-amount AS DECIMAL):
    RETURN gross-amount - discount-amount.
END FUNCTION.

PUT UNFORMATTED STRING(compute-net-total(100, 15)) SKIP. /* 85 */
PUT UNFORMATTED STRING(compute-net-total(40, 0)) SKIP.   /* 40 */
