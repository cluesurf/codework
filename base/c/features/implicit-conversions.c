#include <stddef.h>
#include <stdio.h>

typedef double Meters;

static void walkDistance(Meters distance, char *buffer, size_t capacity) {
    snprintf(buffer, capacity, "%.0fm", distance);
}

int main(void) {
    char first[16];
    char second[16];
    // C implicitly converts int (5) to floating-point Meters (double).
    walkDistance(5, first, sizeof(first));
    walkDistance((Meters)12, second, sizeof(second));
    printf("%s %s\n", first, second);
    return 0;
}
