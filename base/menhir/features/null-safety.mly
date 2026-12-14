%{
let find_city code =
  match code with
  | "BKY" -> Some "Berkeley"
  | _ -> None

let resolve_city code =
  match find_city code with
  | Some city -> city
  | None -> "unknown"
%}

%token <string> CODE
%token EOF
%start <string> lookup
%%

lookup:
  | code = CODE; EOF { resolve_city code }
