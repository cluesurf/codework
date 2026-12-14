#import <Foundation/Foundation.h>

@interface Book : NSObject
@property (nonatomic, copy, readonly) NSString *title;
@property (nonatomic, readonly) NSInteger pages;
- (instancetype)initWithTitle:(NSString *)title pages:(NSInteger)pages;
- (NSString *)summary;
@end

@implementation Book
- (instancetype)initWithTitle:(NSString *)title pages:(NSInteger)pages {
    if ((self = [super init])) {
        _title = [title copy];
        _pages = pages;
    }
    return self;
}
- (NSString *)summary {
    return [NSString stringWithFormat:@"%@ (%ld pages)", self.title, (long)self.pages];
}
@end

int main(void) {
    @autoreleasepool {
        Book *book = [[Book alloc] initWithTitle:@"SICP" pages:657];
        printf("%s\n", [book summary].UTF8String);
    }
    return 0;
}
