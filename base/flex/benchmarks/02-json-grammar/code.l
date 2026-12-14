%option reentrant noyywrap nounput noinput nodefault 8bit

%x JSON_STRING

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

%%

<INITIAL>"{"                    { return TOK_LBRACE; }
<INITIAL>"}"                    { return TOK_RBRACE; }
<INITIAL>"["                    { return TOK_LBRACKET; }
<INITIAL>"]"                    { return TOK_RBRACKET; }
<INITIAL>":"                    { return TOK_COLON; }
<INITIAL>","                    { return TOK_COMMA; }
<INITIAL>"true"                 { return TOK_TRUE; }
<INITIAL>"false"                { return TOK_FALSE; }
<INITIAL>"null"                 { return TOK_NULL; }
<INITIAL>\"                     { BEGIN(JSON_STRING); }
<INITIAL>-?0{DIGIT}+            { return TOK_INVALID; }
<INITIAL>-?{INT}{FRAC}?{EXP}?   { return TOK_NUMBER; }
<INITIAL>[ \t\r\n]+             { /* skip JSON whitespace */ }
<INITIAL>.                      { return TOK_INVALID; }

<JSON_STRING>\"                          { BEGIN(INITIAL); return TOK_STRING; }
<JSON_STRING>\\([\"\\/bfnrt]|u{HEX}{4})  { /* valid RFC 8259 escape */ }
<JSON_STRING>[^\"\\\x00-\x1f]+           { /* valid unescaped span */ }
<JSON_STRING>\\.                         { BEGIN(INITIAL); return TOK_INVALID; }
<JSON_STRING>.|\n                        { BEGIN(INITIAL); return TOK_INVALID; }
<JSON_STRING><<EOF>>                     { BEGIN(INITIAL); return TOK_INVALID; }

%%
