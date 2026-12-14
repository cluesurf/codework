grammar InvoiceSchema;

invoice
    : '<invoice' 'id="' id=IDENT '"' '>' item+ '</invoice>' EOF
    ;

item
    : '<item>' NUMBER '</item>'
    ;

IDENT  : [a-zA-Z0-9_-]+ ;
NUMBER : [0-9]+ ('.' [0-9]+)? ;
WS     : [ \t\r\n]+ -> skip ;
