#import <Foundation/Foundation.h>

static NSString *displayName(NSString *nickname) {
    return nickname != nil ? nickname : @"guest";
}

int main(void) {
    @autoreleasepool {
        NSString *nickname = nil;
        printf("%s %s\n",
               displayName(nickname).UTF8String,
               displayName(@"Ada").UTF8String);
    }
    return 0;
}
