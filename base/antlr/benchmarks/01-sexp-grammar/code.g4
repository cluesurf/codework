// ANTLR 4 grammar for Codework Benchmark 06 S-expressions
grammar code;

program
    : expression EOF
    ;

expression
    : NUMBER                                                     # NumberExpression
    | IDENT                                                      # IdentifierExpression
    | '(' NEG expression ')'                                     # NegExpression
    | '(' binaryOperator expression expression ')'               # BinaryExpression
    | '(' LET IDENT expression expression ')'                    # LetExpression
    | '(' CALL IDENT expression+ ')'                             # CallExpression
    ;

binaryOperator
    : PLUS
    | MINUS
    | STAR
    | SLASH
    ;

LET     : 'let' ;
CALL    : 'call' ;
NEG     : 'neg' ;
PLUS    : '+' ;
MINUS   : '-' ;
STAR    : '*' ;
SLASH   : '/' ;
NUMBER  : '-'? [0-9]+ ('.' [0-9]+)? ;
IDENT   : [A-Za-z_] [A-Za-z0-9_]* ;
COMMENT : '#' ~[\r\n]* -> skip ;
WS      : [ \t\r\n]+ -> skip ;
