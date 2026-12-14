#import <Foundation/Foundation.h>

@interface BankAccount : NSObject
@property (nonatomic, copy, readonly) NSString *owner;
@property (nonatomic, readonly) NSInteger balance;
- (instancetype)initWithOwner:(NSString *)owner balance:(NSInteger)balance;
- (NSInteger)deposit:(NSInteger)amount;
@end

@implementation BankAccount
- (instancetype)initWithOwner:(NSString *)owner balance:(NSInteger)balance {
    if ((self = [super init])) {
        _owner = [owner copy];
        _balance = balance;
    }
    return self;
}
- (NSInteger)deposit:(NSInteger)amount {
    _balance += amount;
    return _balance;
}
@end

int main(void) {
    @autoreleasepool {
        BankAccount *alice = [[BankAccount alloc] initWithOwner:@"Alice" balance:100];
        BankAccount *bob = [[BankAccount alloc] initWithOwner:@"Bob" balance:20];
        printf("%ld %ld\n", (long)[alice deposit:50], (long)bob.balance);
    }
    return 0;
}
