#include <stdio.h>

static const char *platform_sep(void) {
#ifdef _WIN32
    return "\\";
#else
    return "/";
#endif
}

int main(void) {
    printf("%s\n", platform_sep());
    return 0;
}
