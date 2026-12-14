grammar GradeRanges;

grade returns [String letter]
    : GRADE_A EOF { $letter = "A"; }
    | GRADE_B EOF { $letter = "B"; }
    | GRADE_C EOF { $letter = "C"; }
    ;

GRADE_A : '100' | '9' '0'..'9' ;
GRADE_B : '8' '0'..'9' ;
GRADE_C : ('0'..'7')? '0'..'9' ;
WS      : [ \t\r\n]+ -> skip ;
