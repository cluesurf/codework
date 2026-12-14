#import <Foundation/Foundation.h>

// Objective-C allows trailing commas in C initializer lists and enums (not parameter lists).
static NSString *joinTwo(NSString *first, NSString *second) {
    return [NSString stringWithFormat:@"%@-%@", first, second];
}

int main(void) {
    @autoreleasepool {
        NSString *colors[] = {
            @"red",
            @"green",
            @"blue",
        };
        NSUInteger count = sizeof(colors) / sizeof(colors[0]);
        NSString *joined = joinTwo(colors[0], colors[2]);
        printf("%lu %s\n", (unsigned long)count, joined.UTF8String);
    }
    return 0;
}
