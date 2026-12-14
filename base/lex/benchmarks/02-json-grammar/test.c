#include <stdio.h>
#include <string.h>

extern FILE *yyin;
extern char *yytext;
extern int yylex(void);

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
    FILE *stream = tmpfile();
    if (stream == NULL) {
        return 1;
    }
    fwrite(input, 1, strlen(input), stream);
    rewind(stream);
    yyin = stream;

    size_t count = 0;
    int token = 0;
    while ((token = yylex()) != TOK_EOF) {
        if (count >= expected_count || token != expected[count]) {
            fprintf(stderr, "token mismatch on [%s] at index %zu: actual=%d\n", input, count, token);
            fclose(stream);
            return 1;
        }
        count++;
    }
    fclose(stream);
    if (count != expected_count) {
        fprintf(stderr, "token count mismatch on [%s]: expected=%zu actual=%zu\n", input, expected_count, count);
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
    const int expected_leading_zero[] = {
        TOK_LBRACKET, TOK_INVALID, TOK_RBRACKET
    };
    const int expected_bad_escape[] = {
        TOK_INVALID
    };

    int failures = 0;
    failures += verify_tokens("{\"k\":\"a\\n\\u0041\",\"v\":[-0.25e+2,true,null]}", expected_object, sizeof(expected_object) / sizeof(expected_object[0]));
    failures += verify_tokens("[01]", expected_leading_zero, sizeof(expected_leading_zero) / sizeof(expected_leading_zero[0]));
    failures += verify_tokens("\"\\x41\"", expected_bad_escape, sizeof(expected_bad_escape) / sizeof(expected_bad_escape[0]));

    if (failures > 0) {
        return 1;
    }
    printf("status=pass lexer=lex cases=3\n");
    return 0;
}
