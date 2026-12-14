grammar StringLiterals;

greeting returns [String text]
    : STRING EOF { $text = $STRING.text; }
    ;

// Matches strings like "Hello, \"world\"\n" with standard escapes
STRING : '"' ( '\\' ["\\ntr] | ~["\\\r\n] )* '"' ;
WS     : [ \t\r\n]+ -> skip ;
