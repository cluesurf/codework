%{
exception NonPositive of string

let parse_positive text =
  let n = int_of_string text in
  if n <= 0 then raise (NonPositive text) else n

let safe_parse text =
  try parse_positive text with NonPositive _ | Failure _ -> 0
%}

%token <string> TEXT
%token EOF
%start <int> prog
%%

prog:
  | t = TEXT; EOF { safe_parse t }
