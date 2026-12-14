%{
let rec factorial n =
  if n <= 1 then 1 else n * factorial (n - 1)
%}

%token <int> INT
%token EOF
%start <int> prog
%%

prog:
  | n = INT; EOF { factorial n }
  | EOF { factorial 5 }
