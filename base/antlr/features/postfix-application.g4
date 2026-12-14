grammar PostfixCalc;

@members {
    java.util.Deque<Integer> stack = new java.util.ArrayDeque<>();
}

computeScaled returns [int result]
    : item+ EOF { $result = stack.pop(); }
    ;

item
    : INT { stack.push($INT.int); }
    | '+' { int b = stack.pop(); stack.push(stack.pop() + b); }
    | '*' { int b = stack.pop(); stack.push(stack.pop() * b); }
    ;

INT : [0-9]+ ;
WS  : [ \t\r\n]+ -> skip ;
