#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

struct BytePacket {
    size_t length;
    uint8_t bytes[];
};

static int sum_bytes(const struct BytePacket *packet) {
    int total = 0;
    for (size_t i = 0; i < packet->length; i++) total += packet->bytes[i];
    return total;
}

int main(void) {
    struct BytePacket *packet = malloc(sizeof(*packet) + 4);
    packet->length = 4;
    for (size_t i = 0; i < 4; i++) packet->bytes[i] = (uint8_t)((i + 1) * 10);
    printf("%d\n", sum_bytes(packet));
    free(packet);
    return 0;
}
