%{
let add_one x = x + 1
let square x = x * x
let pipeline = [add_one; square]
let apply_all ops start = List.fold_left (fun acc fn -> fn acc) start ops
%}

%token <int> INT
%token EOF
%start <int> prog
%%

prog:
  | n = INT; EOF { apply_all pipeline n }
  | EOF { apply_all pipeline 3 }
