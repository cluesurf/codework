%{
type shape =
  | Circle of float
  | Rectangle of float * float

let area = function
  | Circle r -> Float.pi *. r *. r
  | Rectangle (w, h) -> w *. h
%}

%token CIRCLE RECT EOF
%token <float> NUM
%start <float> shape_area
%%

shape_area:
  | CIRCLE; r = NUM; EOF { area (Circle r) }
  | RECT; w = NUM; h = NUM; EOF { area (Rectangle (w, h)) }
