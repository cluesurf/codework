%{
let first_or_default (items : 'a list) (fallback : 'a) : 'a =
  match items with
  | head :: _ -> head
  | [] -> fallback
%}

%token <int> INT
%token COMMA EOF
%start <int * string> prog
%%

prog:
  | xs = separated_list(COMMA, INT); EOF {
      let first_int = first_or_default (if xs = [] then [10; 20] else xs) 0 in
      let first_str = first_or_default [] "none" in
      (first_int, first_str)
    }
