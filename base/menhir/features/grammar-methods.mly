%token <string> WORD
%token EQUALS EOF
%start <string * string> top
%%

top:
  | p = pair; EOF { p }

pair:
  | k = key; EQUALS; v = value { (k, v) }

key:
  | w = WORD { w }

value:
  | w = WORD { w }
