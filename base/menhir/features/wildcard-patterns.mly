%{
let middle (_, y, _) = y
%}

%token <int> INT
%token COMMA EOF
%start <int> prog
%%

prog:
  | _ = INT; COMMA; y = INT; COMMA; _ = INT; EOF { middle (0, y, 0) }
