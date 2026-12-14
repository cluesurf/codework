#import <Foundation/Foundation.h>

@interface Animal : NSObject
- (NSString *)sound;
@end
@implementation Animal
- (NSString *)sound { return @"..."; }
@end

@interface Dog : Animal
@end
@implementation Dog
- (NSString *)sound { return @"woof"; }
@end

@interface Cat : Animal
@end
@implementation Cat
- (NSString *)sound { return @"meow"; }
@end

int main(void) {
    @autoreleasepool {
        NSArray<Animal *> *animals = @[[Dog new], [Cat new]];
        NSMutableArray<NSString *> *sounds = [NSMutableArray array];
        for (Animal *animal in animals) {
            [sounds addObject:[animal sound]];
        }
        printf("[%s]\n", [sounds componentsJoinedByString:@", "].UTF8String);
    }
    return 0;
}
