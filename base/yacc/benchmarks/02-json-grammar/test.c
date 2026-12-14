#include <ctype.h>
#include <stdio.h>
#include <string.h>
#include "y.tab.h"

static const char *cursor = NULL;

static int is_hex_digit(char value) {
    return isxdigit((unsigned char)value) != 0;
}

int yylex(void) {
    while (*cursor == ' ' || *cursor == '\t' || *cursor == '\r' || *cursor == '\n') {
        cursor++;
    }
    if (*cursor == '\0') {
        return 0;
    }

    char current = *cursor;
    if (current == '{') { cursor++; return TOK_LBRACE; }
    if (current == '}') { cursor++; return TOK_RBRACE; }
    if (current == '[') { cursor++; return TOK_LBRACKET; }
    if (current == ']') { cursor++; return TOK_RBRACKET; }
    if (current == ':') { cursor++; return TOK_COLON; }
    if (current == ',') { cursor++; return TOK_COMMA; }

    if (current == '"') {
        cursor++;
        while (*cursor != '\0' && *cursor != '"') {
            unsigned char byte = (unsigned char)*cursor;
            if (byte < 0x20) {
                return TOK_INVALID;
            }
            if (*cursor == '\\') {
                cursor++;
                char esc = *cursor;
                if (esc == '"' || esc == '\\' || esc == '/' || esc == 'b' ||
                    esc == 'f' || esc == 'n' || esc == 'r' || esc == 't') {
                    cursor++;
                } else if (esc == 'u' &&
                           is_hex_digit(cursor[1]) && is_hex_digit(cursor[2]) &&
                           is_hex_digit(cursor[3]) && is_hex_digit(cursor[4])) {
                    cursor += 5;
                } else {
                    return TOK_INVALID;
                }
            } else {
                cursor++;
            }
        }
        if (*cursor != '"') {
            return TOK_INVALID;
        }
        cursor++;
        return TOK_STRING;
    }

    if (current == '-' || isdigit((unsigned char)current)) {
        if (*cursor == '-') {
            cursor++;
        }
        if (*cursor == '0') {
            cursor++;
            if (isdigit((unsigned char)*cursor)) {
                return TOK_INVALID;
            }
        } else if (*cursor >= '1' && *cursor <= '9') {
            while (isdigit((unsigned char)*cursor)) {
                cursor++;
            }
        } else {
            return TOK_INVALID;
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
        if (*cursor == 'e' || *cursor == 'E') {
            cursor++;
            if (*cursor == '+' || *cursor == '-') {
                cursor++;
            }
            if (!isdigit((unsigned char)*cursor)) {
                return TOK_INVALID;
            }
            while (isdigit((unsigned char)*cursor)) {
                cursor++;
            }
        }
        return TOK_NUMBER;
    }

    if (strncmp(cursor, "true", 4) == 0 && !isalnum((unsigned char)cursor[4])) {
        cursor += 4;
        return TOK_TRUE;
    }
    if (strncmp(cursor, "false", 5) == 0 && !isalnum((unsigned char)cursor[5])) {
        cursor += 5;
        return TOK_FALSE;
    }
    if (strncmp(cursor, "null", 4) == 0 && !isalnum((unsigned char)cursor[4])) {
        cursor += 4;
        return TOK_NULL;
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
        "{}",
        "[]",
        "\"hello\\n\\u0041\"",
        "{\"language\":\"rust\",\"version\":1,\"passed\":true,\"error\":null,\"timings\":[12.5,-0.25e+2,0]}"
    };
    const char *invalid_cases[] = {
        "{\"a\": 1,}",
        "{a: 1}",
        "[01]",
        "\"\\x41\"",
        "[1, 2",
        "true false"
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
