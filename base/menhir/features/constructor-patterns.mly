%{
type shape = Circle of float | Rect of float * float

let area shape =
  match shape with
  | Circle r -> Float.pi *. r *. r
  | Rect (w, h) -> w *. h
%}

%token CIRCLE RECT EOF
%token <float> NUM
%start <float> prog
%%

prog:
  | CIRCLE; r = NUM; EOF { area (Circle r) }
  | RECT; w = NUM; h = NUM; EOF { area (Rect (w, h)) }
