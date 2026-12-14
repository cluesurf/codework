%locations
%union { int ival; }
%token <ival> COUNT SCORE
%nterm <ival> scores total
%%
/* Bison sigils: % directives, $$ result, $n child values, @$ span */
total  : COUNT scores { $$ = $1 + $2; /* 2 + 2 = 4 across @$ */ } ;
scores : SCORE        { $$ = 1; }
       | scores SCORE { $$ = $1 + 1; }
       ;
%%
