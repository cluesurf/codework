// Compile to native binary: clang -O2 -fobjc-arc -framework Foundation native-compilation.m -o hello
#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        printf("Hello, Ada!\n");
    }
    return 0;
}
