grammar SumGrammar;

top returns [int sum]
    : left=INT '+' right=INT EOF
      { $sum = Integer.parseInt($left.text) + Integer.parseInt($right.text); }
    ;

INT : [0-9]+ ;
WS  : [ \t\r\n]+ -> skip ;
