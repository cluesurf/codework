// Index with clangd (via compile_commands.json) for hover types and go-to-definition.
#include <stddef.h>
#include <stdio.h>

static const char *greet(const char *name, char *buffer, size_t capacity) {
    snprintf(buffer, capacity, "Hello, %s!", name);
    return buffer;
}

int main(void) {
    char message[64];
    // LSP hover on greet reports: const char *(const char *, char *, size_t)
    puts(greet("Ada", message, sizeof(message)));
    return 0;
}
