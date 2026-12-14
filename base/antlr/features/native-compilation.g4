grammar HelloNative;

options {
    language = Cpp;
}

hello
    : name=NAME EOF
      { std::cout << "Hello, " << $name.text << "!" << std::endl; }
    ;

NAME : [A-Za-z]+ ;
WS   : [ \t\r\n]+ -> skip ;
