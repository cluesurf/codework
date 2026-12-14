#include <stdchecked.h>
#include <stdio.h>

nt_array_ptr<const char> platform_sep(void) _Checked {
#if defined(_WIN32)
    return "\\";
#else
    return "/";
#endif
}

int main(void) {
    printf("%s\n", platform_sep());
    return 0;
}
