%require "3.2"
%define api.pure full
%define parse.error detailed
%define api.value.type { int }

%code requires {
typedef struct ParserState {
    const char *cursor;
    int node_count;
} ParserState;
}

%param { ParserState *state }

%code {
extern int yylex(YYSTYPE *semantic_value, ParserState *state);
extern void yyerror(ParserState *state, const char *message);
}

%token TOK_LPAREN "("
%token TOK_RPAREN ")"
%token TOK_LET "let"
%token TOK_CALL "call"
%token TOK_NEG "neg"
%token TOK_PLUS "+"
%token TOK_MINUS "-"
%token TOK_STAR "*"
%token TOK_SLASH "/"
%token TOK_NUMBER "number"
%token TOK_IDENT "identifier"
%token TOK_INVALID "invalid token"

%start program

%%

program
    : expression { state->node_count = $1; }
    ;

expression
    : TOK_NUMBER                                                { $$ = 1; }
    | TOK_IDENT                                                 { $$ = 1; }
    | TOK_LPAREN TOK_NEG expression TOK_RPAREN                  { $$ = 1 + $3; }
    | TOK_LPAREN binary_operator expression expression TOK_RPAREN { $$ = 1 + $3 + $4; }
    | TOK_LPAREN TOK_LET TOK_IDENT expression expression TOK_RPAREN { $$ = 1 + $4 + $5; }
    | TOK_LPAREN TOK_CALL TOK_IDENT argument_list TOK_RPAREN    { $$ = 1 + $4; }
    ;

binary_operator
    : TOK_PLUS  { $$ = 0; }
    | TOK_MINUS { $$ = 0; }
    | TOK_STAR  { $$ = 0; }
    | TOK_SLASH { $$ = 0; }
    ;

argument_list
    : expression               { $$ = $1; }
    | argument_list expression { $$ = $1 + $2; }
    ;

%%
