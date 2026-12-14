%{
let make_adder step = fun x -> x + step
let add_five = make_adder 5
%}

%token <int> INT
%token EOF
%start <int> prog
%%

prog:
  | n = INT; EOF { add_five n }
  | EOF { add_five 7 }
