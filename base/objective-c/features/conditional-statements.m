#import <Foundation/Foundation.h>

static void recordSign(NSInteger number, NSMutableArray<NSString *> *log) {
    if (number > 0) {
        [log addObject:@"pos"];
    } else if (number == 0) {
        [log addObject:@"zero"];
    } else {
        [log addObject:@"neg"];
    }
}

int main(void) {
    @autoreleasepool {
        NSMutableArray<NSString *> *log = [NSMutableArray array];
        recordSign(4, log);
        recordSign(0, log);
        recordSign(-9, log);
        printf("%s\n", [log componentsJoinedByString:@","].UTF8String);
    }
    return 0;
}
