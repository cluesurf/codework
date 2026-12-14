#import <Foundation/Foundation.h>

@interface Animal : NSObject
- (NSString *)species;
@end
@implementation Animal
- (NSString *)species { return @"animal"; }
@end

@interface Dog : Animal
@end
@implementation Dog
- (NSString *)species { return @"dog"; }
@end

@interface Producer<__covariant ObjectType> : NSObject
- (instancetype)initWithValue:(ObjectType)value;
- (ObjectType)read;
@end
@implementation Producer { id _value; }
- (instancetype)initWithValue:(id)value { if ((self = [super init])) { _value = value; } return self; }
- (id)read { return _value; }
@end

@interface Consumer<__contravariant ObjectType> : NSObject
- (void)accept:(ObjectType)value;
@end
@implementation Consumer
- (void)accept:(id)value { printf("accepted:%s\n", [(Animal *)value species].UTF8String); }
@end

int main(void) {
    @autoreleasepool {
        Producer<Dog *> *dogProducer = [[Producer alloc] initWithValue:[Dog new]];
        Producer<Animal *> *animalProducer = dogProducer;
        Consumer<Animal *> *animalConsumer = [Consumer new];
        Consumer<Dog *> *dogConsumer = animalConsumer;
        printf("%s\n", [animalProducer read].species.UTF8String);
        [dogConsumer accept:[Dog new]];
    }
    return 0;
}
