%code {
#include <stdio.h>
void yyerror(const char *msg) { fprintf(stderr, "schema error: %s\n", msg); }
}
%token OPEN_INV CLOSE_INV ID_ATTR STRING OPEN_ITEM CLOSE_ITEM NUMBER
%%
invoice   : OPEN_INV ID_ATTR '=' STRING '>' item_list CLOSE_INV ;
item_list : item
          | item_list item
          ;
item      : OPEN_ITEM NUMBER CLOSE_ITEM ;
%%
