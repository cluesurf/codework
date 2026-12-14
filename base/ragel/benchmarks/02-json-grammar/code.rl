#include <stddef.h>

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

%%{
    machine json_scanner;

    digit       = [0-9];
    nonzero     = [1-9];
    integer     = '0' | (nonzero digit*);
    fraction    = '.' digit+;
    exponent    = [eE] [+\-]? digit+;
    number      = '-'? integer fraction? exponent?;
    bad_number  = '-'? '0' digit+;

    unescaped   = (0x20..0x21 | 0x23..0x5B | 0x5D..0x7E | 0x80..0xFF);
    escape      = '\\' (["\\/bfnrt] | 'u' xdigit{4});
    string      = '"' (unescaped | escape)* '"';
    bad_string  = '"' ([^"\\\r\n] | '\\' any)* '"';

    main := |*
        '{'        => { if (count < capacity) tokens[count++] = TOK_LBRACE; };
        '}'        => { if (count < capacity) tokens[count++] = TOK_RBRACE; };
        '['        => { if (count < capacity) tokens[count++] = TOK_LBRACKET; };
        ']'        => { if (count < capacity) tokens[count++] = TOK_RBRACKET; };
        ':'        => { if (count < capacity) tokens[count++] = TOK_COLON; };
        ','        => { if (count < capacity) tokens[count++] = TOK_COMMA; };
        'true'     => { if (count < capacity) tokens[count++] = TOK_TRUE; };
        'false'    => { if (count < capacity) tokens[count++] = TOK_FALSE; };
        'null'     => { if (count < capacity) tokens[count++] = TOK_NULL; };
        string     => { if (count < capacity) tokens[count++] = TOK_STRING; };
        bad_string => { if (count < capacity) tokens[count++] = TOK_INVALID; };
        bad_number => { if (count < capacity) tokens[count++] = TOK_INVALID; };
        number     => { if (count < capacity) tokens[count++] = TOK_NUMBER; };
        [ \t\r\n]+;
        any        => { if (count < capacity) tokens[count++] = TOK_INVALID; };
    *|;
}%%

%% write data;

size_t scan_json(const char *input, size_t length, int *tokens, size_t capacity) {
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
