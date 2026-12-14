#include <stdchecked.h>
#include <stdint.h>
#include <stdio.h>

int main(void) {
    int8_t small = 127;
    uint16_t port = 65535;
    int64_t counter = 1000000000000LL;
    printf("sizes=%zu,%zu,%zu vals=%d,%u,%lld\n",
           sizeof(small), sizeof(port), sizeof(counter),
           small, port, (long long)counter);
    return 0;
}
