%{
(* Embedded verbatim OCaml block inside the Menhir .mly specification *)
let add_fast (a : int) (b : int) : int = a + b
%}

%token <int> INT
%token PLUS EOF
%start <int> expr
%%

expr:
  | a = INT; PLUS; b = INT; EOF {
      add_fast a b
    }
