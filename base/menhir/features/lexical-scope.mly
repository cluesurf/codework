%{
let base = 10
let add_base x = x + base

let caller () =
  let base = 100 in
  let _ = base in
  add_base 5
%}

%token EOF
%start <int> prog
%%

prog:
  | EOF { caller () }
