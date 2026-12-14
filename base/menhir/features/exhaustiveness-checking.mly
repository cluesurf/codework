%{
type traffic_light = Red | Yellow | Green

let next_light light =
  match light with
  | Red -> Green
  | Yellow -> Red
  | Green -> Yellow
%}

%token RED YELLOW GREEN EOF
%start <traffic_light> step
%%

step:
  | RED; EOF { next_light Red }
  | YELLOW; EOF { next_light Yellow }
  | GREEN; EOF { next_light Green }
