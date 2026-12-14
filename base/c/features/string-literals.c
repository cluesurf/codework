#include <stddef.h>
#include <stdio.h>
#include <string.h>

int main(void) {
    const char *greeting = "Hello, \"world\"\n";
    size_t length = strlen(greeting);
    int ends_with_newline = (length > 0 && greeting[length - 1] == '\n');
    printf("%s", greeting);
    printf("length=%zu newline=%d\n", length, ends_with_newline);
    return 0;
}
