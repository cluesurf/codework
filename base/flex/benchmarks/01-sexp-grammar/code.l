%option reentrant noyywrap nounput noinput nodefault 8bit

%{
enum SexpToken {
    TOK_EOF = 0,
    TOK_LPAREN = 1,
    TOK_RPAREN = 2,
    TOK_LET = 3,
    TOK_CALL = 4,
    TOK_NEG = 5,
    TOK_PLUS = 6,
    TOK_MINUS = 7,
    TOK_STAR = 8,
    TOK_SLASH = 9,
    TOK_NUMBER = 10,
    TOK_IDENT = 11,
    TOK_INVALID = 99
};
%}

DIGIT       [0-9]
IDENT_START [A-Za-z_]
IDENT_CONT  [A-Za-z0-9_]
NUMBER      -?{DIGIT}+(\.{DIGIT}+)?

%%

"("                         { return TOK_LPAREN; }
")"                         { return TOK_RPAREN; }
"let"                       { return TOK_LET; }
"call"                      { return TOK_CALL; }
"neg"                       { return TOK_NEG; }
"+"                         { return TOK_PLUS; }
"-"                         { return TOK_MINUS; }
"*"                         { return TOK_STAR; }
"/"                         { return TOK_SLASH; }
{NUMBER}                    { return TOK_NUMBER; }
{IDENT_START}{IDENT_CONT}*  { return TOK_IDENT; }
#[^\r\n]*                   { /* skip line comment */ }
[ \t\r\n]+                  { /* skip whitespace */ }
.                           { return TOK_INVALID; }

%%
