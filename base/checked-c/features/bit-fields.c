#include <stdchecked.h>
#include <stdint.h>
#include <stdio.h>

struct PacketFlags {
    uint8_t version : 3;
    uint8_t priority : 2;
    uint8_t active : 1;
};

int main(void) {
    struct PacketFlags flags = { .version = 5, .priority = 3, .active = 1 };
    printf("v=%u p=%u a=%u size=%zu\n", flags.version, flags.priority, flags.active, sizeof(flags));
    return 0;
}
