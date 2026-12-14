%code {
// Doubles an integer value parsed from the input stream.
static int doubleValue(int n) {
    return n * 2; // Multiply by 2
}
}
%token <int> NUM
%nterm <int> expr
%%
// Apply doubleValue inside a semantic action
expr : NUM { $$ = doubleValue($1); } ;
%%
