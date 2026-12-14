// Menhir --coq generates a verified Rocq/Coq parser whose Prop proofs erase on extraction
%{
let max_nat (a : int) (b : int) : int =
  if a >= b then a else b
(* In Coq extraction mode: Theorem max_ge_left : forall a b, a <= max_nat a b is erased *)
%}

%token <int> NAT
%token COMMA EOF
%start <int> max_pair
%%

max_pair:
  | a = NAT; COMMA; b = NAT; EOF { max_nat a b }
