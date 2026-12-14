%{
type book = { title : string; pages : int }

let format_book b =
  Printf.sprintf "%s (%d pages)" b.title b.pages
%}

%token <string> TITLE
%token <int> PAGES
%token EOF
%start <string> summary
%%

summary:
  | title = TITLE; pages = PAGES; EOF { format_book { title; pages } }
  | EOF { format_book { title = "SICP"; pages = 657 } }
