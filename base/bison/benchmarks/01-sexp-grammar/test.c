#include <ctype.h>
#include <stdio.h>
#include <string.h>
#include "parser.tab.h"

int yylex(YYSTYPE *semantic_value, ParserState *state) {
    *semantic_value = 0;
    const char *cursor = state->cursor;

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
        state->cursor = cursor;
        return 0;
    }

    char current = *cursor;
    if (current == '(') { state->cursor = cursor + 1; return TOK_LPAREN; }
    if (current == ')') { state->cursor = cursor + 1; return TOK_RPAREN; }
    if (current == '+') { state->cursor = cursor + 1; return TOK_PLUS; }
    if (current == '*') { state->cursor = cursor + 1; return TOK_STAR; }
    if (current == '/') { state->cursor = cursor + 1; return TOK_SLASH; }

    if (current == '-' && !isdigit((unsigned char)cursor[1])) {
        state->cursor = cursor + 1;
        return TOK_MINUS;
    }

    if (current == '-' || isdigit((unsigned char)current)) {
        if (*cursor == '-') {
            cursor++;
        }
        if (!isdigit((unsigned char)*cursor)) {
            state->cursor = cursor;
            return TOK_INVALID;
        }
        while (isdigit((unsigned char)*cursor)) {
            cursor++;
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
        state->cursor = cursor;
        return TOK_NUMBER;
    }

    if (isalpha((unsigned char)current) || current == '_') {
        const char *start = cursor;
        cursor++;
        while (isalnum((unsigned char)*cursor) || *cursor == '_') {
            cursor++;
        }
        size_t length = (size_t)(cursor - start);
        state->cursor = cursor;
        if (length == 3 && strncmp(start, "let", 3) == 0) return TOK_LET;
        if (length == 4 && strncmp(start, "call", 4) == 0) return TOK_CALL;
        if (length == 3 && strncmp(start, "neg", 3) == 0) return TOK_NEG;
        return TOK_IDENT;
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
    failures += check_case("42", 1, 1);
    failures += check_case("-3.14", 1, 1);
    failures += check_case("letter", 1, 1);
    failures += check_case("(neg 7.5)", 1, 2);
    failures += check_case("(+ 1 (* 2 3))", 1, 5);
    failures += check_case("(let x 10 (let y (+ x 5) (/ y 3)))", 1, 9);
    failures += check_case("(call clamp (+ x 2) 0 100)", 1, 6);

    failures += check_case("()", 0, 0);
    failures += check_case("(+ 1 2", 0, 0);
    failures += check_case("(let 123 4 5)", 0, 0);
    failures += check_case("(neg 1 2)", 0, 0);
    failures += check_case("(call abs)", 0, 0);
    failures += check_case("1 2", 0, 0);

    if (failures > 0) {
        return 1;
    }
    printf("status=pass parser=bison valid=7 invalid=6\n");
    return 0;
}
