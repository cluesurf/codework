#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>

int main(void) {
    int8_t small = 127;
    uint16_t port = 65535;
    int64_t counter = INT64_C(1000000000000);

    printf("int8_t: size=%zu value=%" PRId8 "\n", sizeof(small), small);
    printf("uint16_t: size=%zu value=%" PRIu16 "\n", sizeof(port), port);
    printf("int64_t: size=%zu value=%" PRId64 "\n", sizeof(counter), counter);
    return 0;
}
