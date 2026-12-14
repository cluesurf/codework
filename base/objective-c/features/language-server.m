// clangd provides hover signature `NSString *greet(NSString *name)`
// and go-to-definition across Objective-C translation units via compile_commands.json.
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
