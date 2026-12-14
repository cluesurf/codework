#include <stdchecked.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

struct BytePacket {
    size_t length;
    uint8_t bytes[];
};

int main(void) {
    size_t n = 4;
    struct BytePacket *pkt = malloc(sizeof(struct BytePacket) + n);
    pkt->length = n;
    uint8_t payload[4] = { 10, 20, 30, 40 };
    int total = 0;
    for (size_t i = 0; i < n; i++) {
        pkt->bytes[i] = payload[i];
        total += pkt->bytes[i];
    }
    printf("%d\n", total);
    free(pkt);
    return 0;
}
