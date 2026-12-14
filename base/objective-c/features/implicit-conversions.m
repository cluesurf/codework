#import <Foundation/Foundation.h>

typedef double Meters;

static NSString *walkDistance(Meters distance) {
    return [NSString stringWithFormat:@"%.0fm", distance];
}

int main(void) {
    @autoreleasepool {
        // Objective-C inherits C arithmetic promotion, converting int 5 to Meters (double).
        printf("%s %s\n",
               walkDistance(5).UTF8String,
               walkDistance((Meters)12).UTF8String);
    }
    return 0;
}
