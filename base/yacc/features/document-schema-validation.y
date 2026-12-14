%{
void yyerror(const char *msg);
%}
%token INVOICE_OPEN INVOICE_CLOSE ID_ATTR ITEM_OPEN ITEM_CLOSE NUMBER
%%
invoice : INVOICE_OPEN ID_ATTR items INVOICE_CLOSE { $$ = $3; }
        ;
items   : item       { $$ = 1; }
        | items item { $$ = $1 + 1; }
        ;
item    : ITEM_OPEN NUMBER ITEM_CLOSE { $$ = $2; }
        ;
%%
