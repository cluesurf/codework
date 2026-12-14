grammar KeyVal;

top   : pair EOF ;
pair  : key '=' value ;
key   : IDENT ;
value : IDENT ;

IDENT : [a-zA-Z0-9_.-]+ ;
WS    : [ \t\r\n]+ -> skip ;
