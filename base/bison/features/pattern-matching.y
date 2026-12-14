%code {
static const char *classifyScore(int score) {
    if (score == 100) return "perfect";
    if (score >= 80)  return "strong";
    if (score >= 60)  return "passing";
    return "retry";
}
}
%union { int ival; const char *sval; }
%token <ival> SCORE
%nterm <sval> rating
%%
rating : SCORE { $$ = classifyScore($1); } ;
%%
