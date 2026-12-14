%{
type point = Point of int * int

let unpack_demo () =
  let Point (x, y) = Point (3, 4) in
  let (name, score) = ("Ada", 42) in
  (x, y, name, score)
%}

%token EOF
%start <int * int * string * int> prog
%%

prog:
  | EOF { unpack_demo () }
