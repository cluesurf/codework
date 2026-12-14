#include <stdchecked.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

struct PacketHeader {
    uint8_t tag;
    uint8_t flags;
    uint16_t length;
};

int main(void) {
    printf("size=%zu offsets=%zu,%zu,%zu\n",
           sizeof(struct PacketHeader),
           offsetof(struct PacketHeader, tag),
           offsetof(struct PacketHeader, flags),
           offsetof(struct PacketHeader, length));
    return 0;
}
