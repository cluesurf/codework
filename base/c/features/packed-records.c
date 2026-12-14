#include <stdint.h>
#include <stdio.h>

struct Header {
    uint8_t tag;
    uint32_t id;
};

struct __attribute__((packed)) PackedHeader {
    uint8_t tag;
    uint32_t id;
};

_Static_assert(sizeof(struct Header) == 8, "Header must be 8 bytes");
_Static_assert(sizeof(struct PackedHeader) == 5, "PackedHeader must be 5 bytes");

int main(void) {
    printf("Header=%zu PackedHeader=%zu\n",
           sizeof(struct Header), sizeof(struct PackedHeader));
    return 0;
}
