%language "c++"
%define api.value.type variant
%code {
static int lineTotal(int unitPrice, int quantity) {
    return unitPrice * quantity;
}
}
%token <int> INT
%nterm <int> total
%%
/* Variant slots enforce static types: lineTotal(15, 3) -> 45 */
total : INT '*' INT { $$ = lineTotal($1, $3); } ;
%%
