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

%token TOK_LBRACE "{"
%token TOK_RBRACE "}"
%token TOK_LBRACKET "["
%token TOK_RBRACKET "]"
%token TOK_COLON ":"
%token TOK_COMMA ","
%token TOK_STRING "string"
%token TOK_NUMBER "number"
%token TOK_TRUE "true"
%token TOK_FALSE "false"
%token TOK_NULL "null"
%token TOK_INVALID "invalid token"

%start json

%%

json
    : value { state->node_count = $1; }
    ;

value
    : object     { $$ = $1; }
    | array      { $$ = $1; }
    | TOK_STRING { $$ = 1; }
    | TOK_NUMBER { $$ = 1; }
    | TOK_TRUE   { $$ = 1; }
    | TOK_FALSE  { $$ = 1; }
    | TOK_NULL   { $$ = 1; }
    ;

object
    : TOK_LBRACE TOK_RBRACE             { $$ = 1; }
    | TOK_LBRACE member_list TOK_RBRACE { $$ = 1 + $2; }
    ;

member_list
    : member                       { $$ = $1; }
    | member_list TOK_COMMA member { $$ = $1 + $3; }
    ;

member
    : TOK_STRING TOK_COLON value { $$ = $3; }
    ;

array
    : TOK_LBRACKET TOK_RBRACKET              { $$ = 1; }
    | TOK_LBRACKET element_list TOK_RBRACKET { $$ = 1 + $2; }
    ;

element_list
    : value                        { $$ = $1; }
    | element_list TOK_COMMA value { $$ = $1 + $3; }
    ;

%%
