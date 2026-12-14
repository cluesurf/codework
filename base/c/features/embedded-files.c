// C23 embeds external files directly at compile time via #embed (-std=c23).
#include <stddef.h>
#include <stdio.h>

static const char version_bytes[] = {
#if defined(__has_embed)
#if __has_embed("version.txt")
#embed "version.txt"
#else
    '1', '.', '4', '.', '0'
#endif
#else
    '1', '.', '4', '.', '0'
#endif
};

int main(void) {
    size_t length = sizeof(version_bytes);
    while (length > 0 && (version_bytes[length - 1] == '\n' || version_bytes[length - 1] == '\r')) {
        length--;
    }
    printf("%.*s (%zu)\n", (int)length, version_bytes, length);
    return 0;
}
