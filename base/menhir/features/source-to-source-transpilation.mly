// Transpiles this typed .mly grammar into readable OCaml source (greet.ml and greet.mli)
%{
let greet (name : string) : string =
  "Hello, " ^ name ^ "!"
%}

%token <string> NAME
%token EOF
%start <string> message
%%

message:
  | name = NAME; EOF { greet name }
  | EOF { greet "Ada" }
