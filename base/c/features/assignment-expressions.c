#include <stddef.h>
#include <stdio.h>
#include <string.h>

static int count_long_words(const char *words[], size_t count) {
    int total = 0;
    for (size_t i = 0; i < count; i++) {
        size_t len;
        if ((len = strlen(words[i])) > 3) {
            total += len > 3 ? 1 : 0;
        }
    }
    return total;
}

int main(void) {
    const char *words[] = {"cat", "apple", "dog", "banana"};
    printf("%d\n", count_long_words(words, 4));
    return 0;
}
