%{
extern int yylex(void);
extern void yyerror(const char *message);
%}

%token TOK_LBRACE TOK_RBRACE TOK_LBRACKET TOK_RBRACKET
%token TOK_COLON TOK_COMMA
%token TOK_STRING TOK_NUMBER TOK_TRUE TOK_FALSE TOK_NULL
%token TOK_INVALID

%start json

%%

json
    : value
    ;

value
    : object
    | array
    | TOK_STRING
    | TOK_NUMBER
    | TOK_TRUE
    | TOK_FALSE
    | TOK_NULL
    ;

object
    : TOK_LBRACE TOK_RBRACE
    | TOK_LBRACE member_list TOK_RBRACE
    ;

member_list
    : member
    | member_list TOK_COMMA member
    ;

member
    : TOK_STRING TOK_COLON value
    ;

array
    : TOK_LBRACKET TOK_RBRACKET
    | TOK_LBRACKET element_list TOK_RBRACKET
    ;

element_list
    : value
    | element_list TOK_COMMA value
    ;

%%
