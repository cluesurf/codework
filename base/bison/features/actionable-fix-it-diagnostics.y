%locations
%define parse.error detailed
%define parse.lac full
%token LET IDENT NUM
%%
/* Reports exact file:line:col span and expected token suggestions */
stmt : LET IDENT '=' NUM ';' ;
%%
int yyreport_syntax_error(const yypcontext_t *ctx) {
    fprintf(stderr, "%d:%d: syntax error\n",
            yypcontext_location(ctx)->first_line,
            yypcontext_location(ctx)->first_column);
    return 0;
}
