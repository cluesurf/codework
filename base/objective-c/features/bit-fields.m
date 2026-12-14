#import <Foundation/Foundation.h>
#include <stdint.h>

typedef struct {
    uint8_t version : 3;
    uint8_t priority : 2;
    uint8_t active : 1;
} PacketFlags;

int main(void) {
    @autoreleasepool {
        PacketFlags flags = { .version = 5, .priority = 3, .active = 1 };
        printf("version=%u priority=%u active=%u size=%zu\n",
               flags.version, flags.priority, flags.active, sizeof(PacketFlags));
    }
    return 0;
}
