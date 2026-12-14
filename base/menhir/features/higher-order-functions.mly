%{
let apply_twice fn value = fn (fn value)
%}

%token <int> INT
%token EOF
%start <int> prog
%%

prog:
  | n = INT; EOF { apply_twice (fun x -> x + 3) n }
  | EOF { apply_twice (fun x -> x + 3) 4 }
