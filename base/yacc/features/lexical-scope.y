%{
static int base = 10;
static int add_base(int x) {
    return x + base;
}
%}
%token NUMBER
%%
call_site : NUMBER {
              int base = 100;
              (void)base;
              $$ = add_base($1); /* resolves enclosing base = 10 */
          }
          ;
%%
