grammar CustomPrecedence;

// Earlier alternative '+++' binds tighter than '+'
// Input "1 + 2 +++ 3" evaluates as 1 + (2 * 3 + 1) = 8
expr returns [int val]
    : l=expr '+++' r=expr { $val = $l.val * $r.val + 1; }
    | l=expr '+'   r=expr { $val = $l.val + $r.val; }
    | INT                 { $val = $INT.int; }
    ;

INT : [0-9]+ ;
WS  : [ \t\r\n]+ -> skip ;
