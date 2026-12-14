%{
module Stats = struct
  let min a b = if a < b then a else b
  let max a b = if a > b then a else b
  let abs x = if x < 0 then -x else x
end

let min = Stats.min
let max = Stats.max
(* Stats.abs is intentionally not imported into local scope *)
%}

%token <int> INT
%token COMMA EOF
%start <int * int> bounds
%%

bounds:
  | a = INT; COMMA; b = INT; EOF { (min a b, max a b) }
  | EOF { (min 3 7, max 3 7) }
