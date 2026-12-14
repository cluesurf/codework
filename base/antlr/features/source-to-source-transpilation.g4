grammar GreetTranspile;

options {
    language = JavaScript;
}

greet returns [text]
    : name=IDENT EOF { $text = "Hello, " + $name.text + "!"; }
    ;

IDENT : [a-zA-Z]+ ;
WS    : [ \t\r\n]+ -> skip ;
