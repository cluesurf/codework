#import <Foundation/Foundation.h>

static NSInteger deallocatedCount = 0;

@class Customer;

@interface CreditCard : NSObject
@property (nonatomic, unsafe_unretained, readonly) Customer *owner;
- (instancetype)initWithOwner:(Customer *)owner;
@end

@interface Customer : NSObject
@property (nonatomic, copy, readonly) NSString *name;
@property (nonatomic, strong, nullable) CreditCard *card;
- (instancetype)initWithName:(NSString *)name;
@end

@implementation CreditCard
- (instancetype)initWithOwner:(Customer *)owner {
    if ((self = [super init])) { _owner = owner; }
    return self;
}
- (void)dealloc { deallocatedCount += 1; }
@end

@implementation Customer
- (instancetype)initWithName:(NSString *)name {
    if ((self = [super init])) { _name = [name copy]; }
    return self;
}
- (void)dealloc { deallocatedCount += 1; }
@end

int main(void) {
    @autoreleasepool {
        Customer *customer = [[Customer alloc] initWithName:@"Ada"];
        customer.card = [[CreditCard alloc] initWithOwner:customer];
        printf("owner=%s ", customer.card.owner.name.UTF8String);
        customer = nil;
        printf("deallocated=%ld\n", (long)deallocatedCount);
    }
    return 0;
}
