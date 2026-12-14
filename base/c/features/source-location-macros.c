#include <stdio.h>

static void log_here(char *out, size_t size) {
    snprintf(out, size, "%s:%d", __FILE__, __LINE__);
}

int main(void) {
    char loc[128];
    log_here(loc, sizeof(loc));
    printf("%s\n", loc);
    return 0;
}
