#include <stdio.h>
#include <string.h>

static const char *input_cursor = NULL;

#define YY_INPUT(buffer, result, maximum_size) do { \
    if (input_cursor == NULL || *input_cursor == '\0') { \
        result = 0; \
    } else { \
        buffer[0] = *input_cursor++; \
        result = 1; \
    } \
} while (0)

#include "parser.c"

static int check_case(const char *source, int expected) {
    input_cursor = source;
    int matched = yyparse();
    if (matched != expected) {
        fprintf(stderr, "mismatch for [%s]: expected=%d actual=%d\n", source, expected, matched);
        return 1;
    }
    return 0;
}

int main(void) {
    const char *valid_cases[] = {
        "42",
        "-3.14",
        "alpha_1",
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
    printf("status=pass valid=%zu invalid=%zu\n", valid_count, invalid_count);
    return 0;
}
