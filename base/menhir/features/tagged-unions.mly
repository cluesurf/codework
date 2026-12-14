%{
type shape =
  | Circle of { radius : float }
  | Rect of { width : float; height : float }

let area = function
  | Circle { radius } -> Float.pi *. radius *. radius
  | Rect { width; height } -> width *. height
%}

%token CIRCLE RECT EOF
%token <float> FLOAT
%start <float> measure
%%

measure:
  | CIRCLE; radius = FLOAT; EOF { area (Circle { radius }) }
  | RECT; width = FLOAT; height = FLOAT; EOF { area (Rect { width; height }) }
