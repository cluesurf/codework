%token <int> NUM
%token OP_TRIPLE_PLUS "+++"
%nterm <int> expr
%left '+'
%left OP_TRIPLE_PLUS
%%
/* 1 + 2 +++ 3 groups as 1 + (2 +++ 3) = 1 + (2*3 + 1) = 8 */
expr : expr '+' expr            { $$ = $1 + $3; }
     | expr OP_TRIPLE_PLUS expr { $$ = $1 * $3 + 1; }
     | NUM                      { $$ = $1; }
     ;
%%
