// Format in place with clang-format: clang-format -i --style=LLVM formatter.m
#import <Foundation/Foundation.h>

static NSString *greet(NSString *name) {
    return [NSString stringWithFormat:@"Hello, %@!", name];
}

int main(void) {
    @autoreleasepool {
        printf("%s\n", greet(@"Ada").UTF8String);
    }
    return 0;
}
