%{
let greeting = "Hello, \"world\"\n"
let ends_with_lf s =
  let len = String.length s in
  len > 0 && s.[len - 1] = '\n'
%}

%token EOF
%start <string * bool> prog
%%

prog:
  | EOF { (greeting, ends_with_lf greeting) }
