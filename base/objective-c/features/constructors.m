#import <Foundation/Foundation.h>

@interface Rectangle : NSObject
@property (nonatomic, readonly) NSInteger width;
@property (nonatomic, readonly) NSInteger height;
@property (nonatomic, readonly) NSInteger area;
- (nullable instancetype)initWithWidth:(NSInteger)width height:(NSInteger)height;
@end

@implementation Rectangle
- (nullable instancetype)initWithWidth:(NSInteger)width height:(NSInteger)height {
    if (width <= 0 || height <= 0) {
        return nil;
    }
    if ((self = [super init])) {
        _width = width;
        _height = height;
        _area = width * height;
    }
    return self;
}
@end

int main(void) {
    @autoreleasepool {
        Rectangle *valid = [[Rectangle alloc] initWithWidth:3 height:6];
        Rectangle *invalid = [[Rectangle alloc] initWithWidth:-1 height:4];
        printf("area=%ld invalid=%s\n", (long)valid.area, invalid == nil ? "nil" : "ok");
    }
    return 0;
}
