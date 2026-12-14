#import <Foundation/Foundation.h>
#include <stdint.h>

int main(void) {
    @autoreleasepool {
        uint32_t backingWord = 0;
        volatile uint32_t *statusRegister = &backingWord;
        *statusRegister = 0x1;
        *statusRegister = 0x2;
        uint32_t firstRead = *statusRegister;
        uint32_t secondRead = *statusRegister;
        printf("0x%x 0x%x\n", firstRead, secondRead);
    }
    return 0;
}
