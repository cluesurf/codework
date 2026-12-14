#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        unsigned int maskA = 0b1100;
        unsigned int maskB = 0b1010;
        unsigned int bitAnd = maskA & maskB;
        unsigned int bitOr = maskA | maskB;
        unsigned int bitXor = maskA ^ maskB;
        unsigned int bitNot4 = (~maskA) & 0b1111;
        printf("%u %u %u %u\n", bitAnd, bitOr, bitXor, bitNot4);
    }
    return 0;
}
