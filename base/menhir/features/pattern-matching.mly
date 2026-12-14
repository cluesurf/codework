%{
let classify_score score =
  match score with
  | 100 -> "perfect"
  | s when s >= 80 && s <= 99 -> "strong"
  | s when s >= 60 && s <= 79 -> "passing"
  | _ -> "retry"
%}

%token <int> SCORE
%token EOF
%start <string> grade
%%

grade:
  | score = SCORE; EOF { classify_score score }
