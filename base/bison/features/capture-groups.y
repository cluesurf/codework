%code {
#include <stdio.h>
}
%union { int ival; char text[16]; }
%token <ival> YEAR MONTH DAY
%nterm <text> us_date
%%
/* Matches 2026-12-13 and captures $1=2026, $3=12, $5=13 */
us_date : YEAR '-' MONTH '-' DAY {
    snprintf($$, sizeof($$), "%02d/%02d/%04d", $3, $5, $1);
} ;
%%
