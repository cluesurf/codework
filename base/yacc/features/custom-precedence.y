%token NUMBER
%left '+'
%left TRIPLE_PLUS
%%
expr : expr '+' expr         { $$ = $1 + $3; }
     | expr TRIPLE_PLUS expr { $$ = $1 * $3 + 1; }
     | NUMBER                { $$ = $1; }
     ;
%%
