#include <stdio.h>
#include <string.h>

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

extern size_t scan_sexp(const char *input, size_t length, int *tokens, size_t capacity);

static int verify_tokens(const char *input, const int *expected, size_t expected_count) {
    int actual[64];
    size_t count = scan_sexp(input, strlen(input), actual, 64);
    if (count != expected_count) {
        fprintf(stderr, "token count mismatch on [%s]: expected=%zu actual=%zu\n", input, expected_count, count);
        return 1;
    }
    for (size_t index = 0; index < count; index++) {
        if (actual[index] != expected[index]) {
            fprintf(stderr, "token mismatch on [%s] at %zu: expected=%d actual=%d\n", input, index, expected[index], actual[index]);
            return 1;
        }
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
    printf("status=pass scanner=ragel cases=3\n");
    return 0;
}
