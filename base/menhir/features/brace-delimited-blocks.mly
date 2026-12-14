%{
let clamp value low high =
  if value < low then low
  else if value > high then high
  else value
%}

%token <int> INT
%token COMMA EOF
%start <int> prog
%%

prog:
  | v = INT; COMMA; lo = INT; COMMA; hi = INT; EOF {
      if v < lo then lo
      else if v > hi then hi
      else v
    }
  | v = INT; EOF { clamp v 0 100 }
