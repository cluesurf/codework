#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        const NSInteger port = 8080;
        NSInteger nextPort = port + 1;
        // port = 9090; // Compile-time error: cannot assign to const variable
        printf("port=%ld nextPort=%ld\n", (long)port, (long)nextPort);
    }
    return 0;
}
