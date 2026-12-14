grammar AddFast;

@members {
    int addFast(int a, int b) {
        return a + b;
    }
}

sumExpr returns [int val]
    : a=INT '+' b=INT { $val = addFast($a.int, $b.int); }
    ;

INT : [0-9]+ ;
WS  : [ \t\r\n]+ -> skip ;
