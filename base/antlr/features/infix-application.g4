grammar DividesInfix;

dividesExpr returns [boolean result]
    : left=INT 'divides' right=INT
      { $result = ($right.int % $left.int) == 0; }
    ;

INT : [0-9]+ ;
WS  : [ \t\r\n]+ -> skip ;
