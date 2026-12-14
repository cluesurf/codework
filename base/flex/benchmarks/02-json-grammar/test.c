#include <stdio.h>
#include "lexer.h"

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

static int verify_has_invalid(const char *input) {
    yyscan_t scanner;
    if (yylex_init(&scanner) != 0) {
        return 1;
    }
    YY_BUFFER_STATE buffer = yy_scan_string(input, scanner);

    int saw_invalid = 0;
    int token = 0;
    while ((token = yylex(scanner)) != TOK_EOF) {
        if (token == TOK_INVALID) {
            saw_invalid = 1;
            break;
        }
    }
    yy_delete_buffer(buffer, scanner);
    yylex_destroy(scanner);

    if (!saw_invalid) {
        fprintf(stderr, "expected invalid token on [%s]\n", input);
        return 1;
    }
    return 0;
}

int main(void) {
    const int expected_object[] = {
        TOK_LBRACE, TOK_STRING, TOK_COLON, TOK_STRING, TOK_COMMA,
        TOK_STRING, TOK_COLON, TOK_LBRACKET, TOK_NUMBER, TOK_COMMA,
        TOK_TRUE, TOK_COMMA, TOK_NULL, TOK_RBRACKET, TOK_RBRACE
    };

    int failures = 0;
    failures += verify_tokens("{\"k\":\"a\\n\\u0041\",\"v\":[-0.25e+2,true,null]}", expected_object, sizeof(expected_object) / sizeof(expected_object[0]));
    failures += verify_has_invalid("[01]");
    failures += verify_has_invalid("\"\\x41\"");
    failures += verify_has_invalid("\"unterminated");

    if (failures > 0) {
        return 1;
    }
    printf("status=pass lexer=flex cases=4\n");
    return 0;
}
