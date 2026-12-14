%{
static int line_total(int unit_price, int quantity) {
    return unit_price * quantity;
}
%}
%union { int ival; }
%token <ival> INT_LIT
%type <ival> total
%%
total : INT_LIT '*' INT_LIT { $$ = line_total($1, $3); }
      ;
%%
