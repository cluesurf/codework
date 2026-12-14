#include <stddef.h>
#include <stdio.h>

static const char *describe_int(char *buffer, size_t capacity, int value) {
    snprintf(buffer, capacity, "int: %d", value); return buffer;
}
static const char *describe_text(char *buffer, size_t capacity, const char *value) {
    snprintf(buffer, capacity, "text: %s", value); return buffer;
}
static const char *describe_pair(char *buffer, size_t capacity, int first, int second) {
    snprintf(buffer, capacity, "pair: %d", first + second); return buffer;
}

#define DESCRIBE_1(buffer, capacity, value) _Generic((value), \
    int: describe_int, char *: describe_text, const char *: describe_text \
)((buffer), (capacity), (value))
#define DESCRIBE_2(buffer, capacity, a, b) describe_pair((buffer), (capacity), (a), (b))
#define DESCRIBE_PICK(_1, _2, NAME, ...) NAME
#define describe(buffer, capacity, ...) \
    DESCRIBE_PICK(__VA_ARGS__, DESCRIBE_2, DESCRIBE_1, 0)((buffer), (capacity), __VA_ARGS__)

int main(void) {
    char output[32];
    puts(describe(output, sizeof(output), 42));
    puts(describe(output, sizeof(output), "hi"));
    puts(describe(output, sizeof(output), 3, 4));
    return 0;
}
