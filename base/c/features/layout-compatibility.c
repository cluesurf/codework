#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

struct PacketHeader {
    uint8_t tag;
    uint8_t flags;
    uint16_t length;
};

_Static_assert(sizeof(struct PacketHeader) == 4, "PacketHeader must be 4 bytes");
_Static_assert(offsetof(struct PacketHeader, tag) == 0, "tag offset must be 0");
_Static_assert(offsetof(struct PacketHeader, flags) == 1, "flags offset must be 1");
_Static_assert(offsetof(struct PacketHeader, length) == 2, "length offset must be 2");

int main(void) {
    printf("size=%zu offsets=(%zu, %zu, %zu)\n",
           sizeof(struct PacketHeader),
           offsetof(struct PacketHeader, tag),
           offsetof(struct PacketHeader, flags),
           offsetof(struct PacketHeader, length));
    return 0;
}
