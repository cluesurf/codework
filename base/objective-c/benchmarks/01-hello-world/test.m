#import "code.m"
#include <stdio.h>

int main(int argc, const char *argv[]) {
    (void)argc;
    (void)argv;
    @autoreleasepool {
        printf("%s\n", greeting());
    }
    return 0;
}
