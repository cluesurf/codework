#include <stdio.h>

static const char *classify(int temperature) {
    const char *const tier = (temperature >= 30) ? "hot"
                           : (temperature >= 15) ? "mild"
                           : "cold";
    return tier;
}

int main(void) {
    printf("%s %s %s\n", classify(32), classify(20), classify(5));
    return 0;
}
