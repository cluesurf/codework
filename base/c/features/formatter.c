// Format deterministically with clang-format: clang-format -i --style=LLVM formatter.c
#include <stddef.h>
#include <stdio.h>

static void greet(const char *name, char *buffer, size_t capacity) {
    snprintf(buffer, capacity, "Hello, %s!", name);
}

int main(void) {
    char message[64];
    greet("Ada", message, sizeof(message));
    puts(message);
    return 0;
}
