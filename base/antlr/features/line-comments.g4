grammar DoubleValue;

// Compute 2 * n for an integer parameter
doubleValue[int n] returns [int val]
    : EOF { $val = 2 * $n; } // multiply parameter by 2
    ;

WS : [ \t\r\n]+ -> skip ;
