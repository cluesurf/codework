%{
let http_label code =
  match code with
  | 200 -> "OK"
  | 404 -> "Not Found"
  | 500 -> "Internal Server Error"
  | _ -> "other"
%}

%token <int> STATUS
%token EOF
%start <string> status_text
%%

status_text:
  | code = STATUS; EOF { http_label code }
