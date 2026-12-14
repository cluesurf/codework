#include <ctype.h>
#include <stdio.h>
#include <string.h>
#include "parser.tab.h"

static int is_hex_digit(char value) {
    return isxdigit((unsigned char)value) != 0;
}

int yylex(YYSTYPE *semantic_value, ParserState *state) {
    *semantic_value = 0;
    const char *cursor = state->cursor;

    while (*cursor == ' ' || *cursor == '\t' || *cursor == '\r' || *cursor == '\n') {
        cursor++;
    }
    if (*cursor == '\0') {
        state->cursor = cursor;
        return 0;
    }

    char current = *cursor;
    if (current == '{') { state->cursor = cursor + 1; return TOK_LBRACE; }
    if (current == '}') { state->cursor = cursor + 1; return TOK_RBRACE; }
    if (current == '[') { state->cursor = cursor + 1; return TOK_LBRACKET; }
    if (current == ']') { state->cursor = cursor + 1; return TOK_RBRACKET; }
    if (current == ':') { state->cursor = cursor + 1; return TOK_COLON; }
    if (current == ',') { state->cursor = cursor + 1; return TOK_COMMA; }

    if (current == '"') {
        cursor++;
        while (*cursor != '\0' && *cursor != '"') {
            unsigned char byte = (unsigned char)*cursor;
            if (byte < 0x20) {
                state->cursor = cursor;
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
                    state->cursor = cursor;
                    return TOK_INVALID;
                }
            } else {
                cursor++;
            }
        }
        if (*cursor != '"') {
            state->cursor = cursor;
            return TOK_INVALID;
        }
        state->cursor = cursor + 1;
        return TOK_STRING;
    }

    if (current == '-' || isdigit((unsigned char)current)) {
        if (*cursor == '-') {
            cursor++;
        }
        if (*cursor == '0') {
            cursor++;
            if (isdigit((unsigned char)*cursor)) {
                state->cursor = cursor;
                return TOK_INVALID;
            }
        } else if (*cursor >= '1' && *cursor <= '9') {
            while (isdigit((unsigned char)*cursor)) {
                cursor++;
            }
        } else {
            state->cursor = cursor;
            return TOK_INVALID;
        }
        if (*cursor == '.') {
            cursor++;
            if (!isdigit((unsigned char)*cursor)) {
                state->cursor = cursor;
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
                state->cursor = cursor;
                return TOK_INVALID;
            }
            while (isdigit((unsigned char)*cursor)) {
                cursor++;
            }
        }
        state->cursor = cursor;
        return TOK_NUMBER;
    }

    if (strncmp(cursor, "true", 4) == 0 && !isalnum((unsigned char)cursor[4])) {
        state->cursor = cursor + 4;
        return TOK_TRUE;
    }
    if (strncmp(cursor, "false", 5) == 0 && !isalnum((unsigned char)cursor[5])) {
        state->cursor = cursor + 5;
        return TOK_FALSE;
    }
    if (strncmp(cursor, "null", 4) == 0 && !isalnum((unsigned char)cursor[4])) {
        state->cursor = cursor + 4;
        return TOK_NULL;
    }

    state->cursor = cursor + 1;
    return TOK_INVALID;
}

void yyerror(ParserState *state, const char *message) {
    (void)state;
    (void)message;
}

static int check_case(const char *source, int expected_accept, int expected_nodes) {
    ParserState state = { source, 0 };
    int accepted = (yyparse(&state) == 0) ? 1 : 0;
    if (accepted != expected_accept) {
        fprintf(stderr, "mismatch on [%s]: expected=%d actual=%d\n", source, expected_accept, accepted);
        return 1;
    }
    if (expected_accept && state.node_count != expected_nodes) {
        fprintf(stderr, "node count mismatch on [%s]: expected=%d actual=%d\n", source, expected_nodes, state.node_count);
        return 1;
    }
    return 0;
}

int main(void) {
    int failures = 0;
    failures += check_case("{}", 1, 1);
    failures += check_case("[]", 1, 1);
    failures += check_case("\"hello\\n\\u0041\"", 1, 1);
    failures += check_case("{\"language\":\"rust\",\"version\":1,\"passed\":true,\"error\":null,\"timings\":[12.5,-0.25e+2,0]}", 1, 9);

    failures += check_case("{\"a\": 1,}", 0, 0);
    failures += check_case("{a: 1}", 0, 0);
    failures += check_case("[01]", 0, 0);
    failures += check_case("\"\\x41\"", 0, 0);
    failures += check_case("[1, 2", 0, 0);
    failures += check_case("true false", 0, 0);

    if (failures > 0) {
        return 1;
    }
    printf("status=pass parser=bison valid=4 invalid=6\n");
    return 0;
}
