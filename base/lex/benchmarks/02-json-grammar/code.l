%{
enum JsonToken {
    TOK_EOF = 0,
    TOK_LBRACE = 1,
    TOK_RBRACE = 2,
    TOK_LBRACKET = 3,
    TOK_RBRACKET = 4,
    TOK_COLON = 5,
    TOK_COMMA = 6,
    TOK_STRING = 7,
    TOK_NUMBER = 8,
    TOK_TRUE = 9,
    TOK_FALSE = 10,
    TOK_NULL = 11,
    TOK_INVALID = 99
};
%}

DIGIT    [0-9]
NONZERO  [1-9]
HEX      [0-9A-Fa-f]
INT      0|({NONZERO}{DIGIT}*)
FRAC     \.{DIGIT}+
EXP      [eE][+-]?{DIGIT}+
ESCAPE   \\([\"\\/bfnrt]|u{HEX}{4})
UNESC    [^\"\\\001-\037]

%%

"{"                         { return TOK_LBRACE; }
"}"                         { return TOK_RBRACE; }
"["                         { return TOK_LBRACKET; }
"]"                         { return TOK_RBRACKET; }
":"                         { return TOK_COLON; }
","                         { return TOK_COMMA; }
"true"                      { return TOK_TRUE; }
"false"                     { return TOK_FALSE; }
"null"                      { return TOK_NULL; }
\"({UNESC}|{ESCAPE})*\"     { return TOK_STRING; }
\"([^\"\n]|\\.)*\"          { return TOK_INVALID; }
-?0{DIGIT}+                 { return TOK_INVALID; }
-?{INT}{FRAC}?{EXP}?        { return TOK_NUMBER; }
[ \t\r\n]+                  { /* skip JSON whitespace */ }
.                           { return TOK_INVALID; }

%%

int yywrap(void) {
    return 1;
}
