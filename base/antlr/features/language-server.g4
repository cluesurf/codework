grammar GreetLsp;

program  : greeting EOF ;
greeting : greet ;
greet    : 'Hello,' NAME '!' ;

NAME : [A-Za-z]+ ;
WS   : [ \t\r\n]+ -> skip ;
