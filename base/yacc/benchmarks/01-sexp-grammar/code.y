%{
extern int yylex(void);
extern void yyerror(const char *message);
%}

%token TOK_LPAREN TOK_RPAREN
%token TOK_LET TOK_CALL TOK_NEG
%token TOK_PLUS TOK_MINUS TOK_STAR TOK_SLASH
%token TOK_NUMBER TOK_IDENT TOK_INVALID

%start program

%%

program
    : expression
    ;

expression
    : TOK_NUMBER
    | TOK_IDENT
    | TOK_LPAREN TOK_NEG expression TOK_RPAREN
    | TOK_LPAREN binary_operator expression expression TOK_RPAREN
    | TOK_LPAREN TOK_LET TOK_IDENT expression expression TOK_RPAREN
    | TOK_LPAREN TOK_CALL TOK_IDENT argument_list TOK_RPAREN
    ;

binary_operator
    : TOK_PLUS
    | TOK_MINUS
    | TOK_STAR
    | TOK_SLASH
    ;

argument_list
    : expression
    | argument_list expression
    ;

%%
