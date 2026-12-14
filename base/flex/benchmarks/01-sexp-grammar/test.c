#include <stdio.h>
#include "lexer.h"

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

static int verify_tokens(const char *input, const int *expected, size_t expected_count) {
    yyscan_t scanner;
    if (yylex_init(&scanner) != 0) {
        return 1;
    }
    YY_BUFFER_STATE buffer = yy_scan_string(input, scanner);

    size_t count = 0;
    int token = 0;
    while ((token = yylex(scanner)) != TOK_EOF) {
        if (count >= expected_count || token != expected[count]) {
            fprintf(stderr, "token mismatch on [%s] at index %zu: actual=%d\n", input, count, token);
            yy_delete_buffer(buffer, scanner);
            yylex_destroy(scanner);
            return 1;
        }
        count++;
    }
    yy_delete_buffer(buffer, scanner);
    yylex_destroy(scanner);

    if (count != expected_count) {
        fprintf(stderr, "token count mismatch on [%s]: expected=%zu actual=%zu\n", input, expected_count, count);
        return 1;
    }
    return 0;
}

int main(void) {
    const int expected_let[] = {
        TOK_LPAREN, TOK_LET, TOK_IDENT, TOK_NUMBER,
        TOK_LPAREN, TOK_PLUS, TOK_IDENT, TOK_NUMBER, TOK_RPAREN,
        TOK_RPAREN
    };
    const int expected_call[] = {
        TOK_LPAREN, TOK_CALL, TOK_IDENT,
        TOK_LPAREN, TOK_NEG, TOK_NUMBER, TOK_RPAREN,
        TOK_IDENT, TOK_RPAREN
    };
    const int expected_invalid[] = {
        TOK_LPAREN, TOK_PLUS, TOK_INVALID, TOK_NUMBER, TOK_RPAREN
    };

    int failures = 0;
    failures += verify_tokens("(let x -3.14 (+ x 5)) # comment\n", expected_let, sizeof(expected_let) / sizeof(expected_let[0]));
    failures += verify_tokens("(call clamp (neg 7.5) letter)", expected_call, sizeof(expected_call) / sizeof(expected_call[0]));
    failures += verify_tokens("(+ @ 1)", expected_invalid, sizeof(expected_invalid) / sizeof(expected_invalid[0]));

    if (failures > 0) {
        return 1;
    }
    printf("status=pass lexer=flex cases=3\n");
    return 0;
}
