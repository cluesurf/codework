// One shared .mly compiles via Menhir to native OCaml (ocamlopt) and JavaScript (js_of_ocaml)
%{
let greet name = "Hello, " ^ name ^ "!"
%}

%token <string> NAME
%token EOF
%start <string> greeting
%%

greeting:
  | name = NAME; EOF { greet name }
