#import <Foundation/Foundation.h>
#include <stddef.h>
#include <stdint.h>

typedef struct {
    uint8_t tag;
    uint8_t flags;
    uint16_t length;
} PacketHeader;

_Static_assert(sizeof(PacketHeader) == 4, "PacketHeader must match C 4-byte layout");

int main(void) {
    @autoreleasepool {
        printf("size=%zu offsets=(%zu, %zu, %zu)\n",
               sizeof(PacketHeader),
               offsetof(PacketHeader, tag),
               offsetof(PacketHeader, flags),
               offsetof(PacketHeader, length));
    }
    return 0;
}
