#include <stddef.h>
#include <stdio.h>

// C allows trailing commas in initializer lists and enums (not parameter lists).
static void joinTwo(char *buffer, size_t capacity, const char *first, const char *second) {
    snprintf(buffer, capacity, "%s-%s", first, second);
}

int main(void) {
    const char *colors[] = {
        "red",
        "green",
        "blue",
    };
    size_t count = sizeof(colors) / sizeof(colors[0]);
    char combined[32];
    joinTwo(combined, sizeof(combined), colors[0], colors[2]);
    printf("%zu %s\n", count, combined);
    return 0;
}
