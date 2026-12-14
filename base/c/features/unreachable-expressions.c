#include <stdio.h>
#include <stdlib.h>

#if defined(__STDC_VERSION__) && __STDC_VERSION__ >= 202311L
#include <stddef.h>
#define UNREACHABLE_BRANCH() unreachable()
#elif defined(__GNUC__) || defined(__clang__)
#define UNREACHABLE_BRANCH() __builtin_unreachable()
#else
#define UNREACHABLE_BRANCH() abort()
#endif

static const char *parityLabel(int value) {
    switch (abs(value) % 2) {
        case 0: return "even";
        case 1: return "odd";
        default: UNREACHABLE_BRANCH();
    }
}

int main(void) {
    printf("%s %s\n", parityLabel(4), parityLabel(7));
    return 0;
}
