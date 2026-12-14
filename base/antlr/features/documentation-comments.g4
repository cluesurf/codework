grammar DoubleDoc;

/**
 * Doubles the supplied integer parameter.
 * @param n input integer
 * @return val equal to 2 * n (double(6) -> 12)
 */
doubleRule[int n] returns [int val]
    : EOF { $val = 2 * $n; }
    ;
