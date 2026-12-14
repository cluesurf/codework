#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        NSInteger binary = 0b101010;
        NSInteger octal = 052;
        NSInteger hexadecimal = 0x2A;
        BOOL allEqual = (binary == 42) && (octal == 42) && (hexadecimal == 42);
        printf("%ld %ld %ld equal=%s\n",
               (long)binary, (long)octal, (long)hexadecimal,
               allEqual ? "YES" : "NO");
    }
    return 0;
}
