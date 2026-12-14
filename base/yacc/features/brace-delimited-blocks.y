%{
static int clamp(int value, int low, int high) {
    if (value < low) {
        return low;
    }
    if (value > high) {
        return high;
    }
    return value;
}
%}
%token NUMBER
%%
bounded : NUMBER ',' NUMBER ',' NUMBER { $$ = clamp($1, $3, $5); }
        ;
%%
