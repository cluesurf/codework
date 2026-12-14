// ANTLR 4 grammar for RFC 8259 JSON
grammar code;

json
    : value EOF
    ;

object
    : '{' (pair (',' pair)*)? '}'
    ;

pair
    : STRING ':' value
    ;

array
    : '[' (value (',' value)*)? ']'
    ;

value
    : object   # ObjectValue
    | array    # ArrayValue
    | STRING   # StringValue
    | NUMBER   # NumberValue
    | TRUE     # TrueValue
    | FALSE    # FalseValue
    | NULL     # NullValue
    ;

TRUE   : 'true' ;
FALSE  : 'false' ;
NULL   : 'null' ;

STRING
    : '"' (ESCAPE | SAFE_CODEPOINT)* '"'
    ;

fragment ESCAPE
    : '\\' (["\\/bfnrt] | UNICODE)
    ;

fragment UNICODE
    : 'u' HEX HEX HEX HEX
    ;

fragment HEX
    : [0-9a-fA-F]
    ;

fragment SAFE_CODEPOINT
    : ~["\\\u0000-\u001F]
    ;

NUMBER
    : '-'? INTEGER ('.' [0-9]+)? EXPONENT?
    ;

fragment INTEGER
    : '0'
    | [1-9] [0-9]*
    ;

fragment EXPONENT
    : [Ee] [+-]? [0-9]+
    ;

WS
    : [ \t\r\n]+ -> skip
    ;
