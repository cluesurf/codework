%{
let second_value (_, second) = second
%}

%token <string> STR
%token <int> INT
%token COMMA EOF
%start <int> prog
%%

prog:
  | _ = STR; COMMA; value = INT; EOF { second_value ("ignored", value) }
