%{
type json =
  | Object of (string * json) list
  | Array of json list
  | String of string
  | Number of float
  | Bool of bool
  | Null
%}

%token LBRACE RBRACE LBRACKET RBRACKET
%token COLON COMMA
%token <string> STRING
%token <float> NUMBER
%token TRUE FALSE NULL
%token EOF

%start <json> document

%%

document:
  | value = json_value; EOF { value }

json_value:
  | LBRACE; pairs = separated_list(COMMA, member); RBRACE { Object pairs }
  | LBRACKET; items = separated_list(COMMA, json_value); RBRACKET { Array items }
  | text = STRING { String text }
  | value = NUMBER { Number value }
  | TRUE { Bool true }
  | FALSE { Bool false }
  | NULL { Null }

member:
  | key = STRING; COLON; value = json_value { (key, value) }
