#include <stddef.h>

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

%%{
    machine sexp_scanner;

    digit       = [0-9];
    ident_start = [A-Za-z_];
    ident_cont  = [A-Za-z0-9_];
    number      = '-'? digit+ ('.' digit+)?;
    ident       = ident_start ident_cont*;

    main := |*
        '('     => { if (count < capacity) tokens[count++] = TOK_LPAREN; };
        ')'     => { if (count < capacity) tokens[count++] = TOK_RPAREN; };
        'let'   => { if (count < capacity) tokens[count++] = TOK_LET; };
        'call'  => { if (count < capacity) tokens[count++] = TOK_CALL; };
        'neg'   => { if (count < capacity) tokens[count++] = TOK_NEG; };
        '+'     => { if (count < capacity) tokens[count++] = TOK_PLUS; };
        '-'     => { if (count < capacity) tokens[count++] = TOK_MINUS; };
        '*'     => { if (count < capacity) tokens[count++] = TOK_STAR; };
        '/'     => { if (count < capacity) tokens[count++] = TOK_SLASH; };
        number  => { if (count < capacity) tokens[count++] = TOK_NUMBER; };
        ident   => { if (count < capacity) tokens[count++] = TOK_IDENT; };
        '#' [^\r\n]*;
        [ \t\r\n]+;
        any     => { if (count < capacity) tokens[count++] = TOK_INVALID; };
    *|;
}%%

%% write data;

size_t scan_sexp(const char *input, size_t length, int *tokens, size_t capacity) {
    int cs = 0;
    int act = 0;
    const char *ts = NULL;
    const char *te = NULL;
    const char *p = input;
    const char *pe = input + length;
    const char *eof = pe;
    size_t count = 0;

    (void)ts;
    (void)te;

    %% write init;
    %% write exec;

    return count;
}
