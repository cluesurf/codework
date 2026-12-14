#include <ctype.h>
#include <stdio.h>
#include <string.h>
#include "y.tab.h"

static const char *cursor = NULL;

int yylex(void) {
    while (*cursor != '\0') {
        if (*cursor == ' ' || *cursor == '\t' || *cursor == '\r' || *cursor == '\n') {
            cursor++;
            continue;
        }
        if (*cursor == '#') {
            while (*cursor != '\0' && *cursor != '\n') {
                cursor++;
            }
            continue;
        }
        break;
    }

    if (*cursor == '\0') {
        return 0;
    }

    char current = *cursor;
    if (current == '(') { cursor++; return TOK_LPAREN; }
    if (current == ')') { cursor++; return TOK_RPAREN; }
    if (current == '+') { cursor++; return TOK_PLUS; }
    if (current == '*') { cursor++; return TOK_STAR; }
    if (current == '/') { cursor++; return TOK_SLASH; }

    if (current == '-' && !isdigit((unsigned char)cursor[1])) {
        cursor++;
        return TOK_MINUS;
    }

    if (current == '-' || isdigit((unsigned char)current)) {
        if (*cursor == '-') {
            cursor++;
        }
        if (!isdigit((unsigned char)*cursor)) {
            return TOK_INVALID;
        }
        while (isdigit((unsigned char)*cursor)) {
            cursor++;
        }
        if (*cursor == '.') {
            cursor++;
            if (!isdigit((unsigned char)*cursor)) {
                return TOK_INVALID;
            }
            while (isdigit((unsigned char)*cursor)) {
                cursor++;
            }
        }
        return TOK_NUMBER;
    }

    if (isalpha((unsigned char)current) || current == '_') {
        const char *start = cursor;
        cursor++;
        while (isalnum((unsigned char)*cursor) || *cursor == '_') {
            cursor++;
        }
        size_t length = (size_t)(cursor - start);
        if (length == 3 && strncmp(start, "let", 3) == 0) return TOK_LET;
        if (length == 4 && strncmp(start, "call", 4) == 0) return TOK_CALL;
        if (length == 3 && strncmp(start, "neg", 3) == 0) return TOK_NEG;
        return TOK_IDENT;
    }

    cursor++;
    return TOK_INVALID;
}

void yyerror(const char *message) {
    (void)message;
}

static int check_case(const char *source, int expected_status) {
    cursor = source;
    int status = yyparse();
    int accepted = (status == 0) ? 1 : 0;
    if (accepted != expected_status) {
        fprintf(stderr, "mismatch on [%s]: expected=%d actual=%d\n", source, expected_status, accepted);
        return 1;
    }
    return 0;
}

int main(void) {
    const char *valid_cases[] = {
        "42",
        "-3.14",
        "letter",
        "(neg 7.5)",
        "(+ 1 (* 2 3))",
        "(let x 10 (let y (+ x 5) (/ y 3)))",
        "(call clamp (+ x 2) 0 100)"
    };
    const char *invalid_cases[] = {
        "()",
        "(+ 1 2",
        "(let 123 4 5)",
        "(neg 1 2)",
        "(call abs)",
        "1 2"
    };

    int failures = 0;
    size_t valid_count = sizeof(valid_cases) / sizeof(valid_cases[0]);
    size_t invalid_count = sizeof(invalid_cases) / sizeof(invalid_cases[0]);

    for (size_t index = 0; index < valid_count; index++) {
        failures += check_case(valid_cases[index], 1);
    }
    for (size_t index = 0; index < invalid_count; index++) {
        failures += check_case(invalid_cases[index], 0);
    }
    if (failures > 0) {
        return 1;
    }
    printf("status=pass parser=yacc valid=%zu invalid=%zu\n", valid_count, invalid_count);
    return 0;
}
