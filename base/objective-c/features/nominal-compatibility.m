#import <Foundation/Foundation.h>

@interface Account : NSObject
@property (nonatomic, readonly) NSInteger identifier;
- (instancetype)initWithIdentifier:(NSInteger)identifier;
@end
@implementation Account
- (instancetype)initWithIdentifier:(NSInteger)identifier {
    if ((self = [super init])) { _identifier = identifier; }
    return self;
}
@end

@interface Customer : NSObject
@property (nonatomic, readonly) NSInteger identifier;
- (instancetype)initWithIdentifier:(NSInteger)identifier;
@end
@implementation Customer
- (instancetype)initWithIdentifier:(NSInteger)identifier {
    if ((self = [super init])) { _identifier = identifier; }
    return self;
}
@end

static NSString *closeAccount(Account *account) {
    return [NSString stringWithFormat:@"closed-%ld", (long)account.identifier];
}

int main(void) {
    @autoreleasepool {
        Account *account = [[Account alloc] initWithIdentifier:1];
        Customer *customer = [[Customer alloc] initWithIdentifier:1];
        (void)customer;
        // closeAccount(customer); // Compile-time error: incompatible pointer types
        printf("%s\n", closeAccount(account).UTF8String);
    }
    return 0;
}
