%token <int> INT
%token PLUS TRIPLE_PLUS EOF
%left PLUS
%left TRIPLE_PLUS
%start <int> prog
%%

prog:
  | e = expr; EOF { e }

expr:
  | n = INT { n }
  | a = expr; PLUS; b = expr { a + b }
  | a = expr; TRIPLE_PLUS; b = expr { (a * b) + 1 }
