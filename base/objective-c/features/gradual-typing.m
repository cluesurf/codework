#import <Foundation/Foundation.h>

static id loadRaw(BOOL flag) {
    return flag ? @21 : @"bad";
}

static NSInteger doubleCount(NSInteger count) {
    return count * 2;
}

static NSInteger checkedDouble(id raw) {
    if (![raw isKindOfClass:[NSNumber class]]) {
        @throw [NSException exceptionWithName:@"ContractError" reason:@"expected number" userInfo:nil];
    }
    return doubleCount([(NSNumber *)raw integerValue]);
}

int main(void) {
    @autoreleasepool {
        printf("%ld\n", (long)checkedDouble(loadRaw(YES)));
        @try {
            checkedDouble(loadRaw(NO));
        } @catch (NSException *exception) {
            printf("%s\n", exception.name.UTF8String);
        }
    }
    return 0;
}
