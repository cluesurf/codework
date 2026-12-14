grammar GreetShared;

// Single target-neutral grammar compiled via -Dlanguage=JavaScript, Java, or Rust
greet
    : 'Hello,' name=IDENT '!' EOF
    ;

IDENT : [a-zA-Z]+ ;
WS    : [ \t\r\n]+ -> skip ;
