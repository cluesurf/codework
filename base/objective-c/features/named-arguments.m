#import <Foundation/Foundation.h>

typedef struct {
    const char *host;
    NSInteger port;
    BOOL tls;
} ConnectOptions;

static NSString *connectWithOptions(ConnectOptions options) {
    NSString *scheme = options.tls ? @"https" : @"http";
    return [NSString stringWithFormat:@"%@://%s:%ld", scheme, options.host, (long)options.port];
}

int main(void) {
    @autoreleasepool {
        NSString *url = connectWithOptions((ConnectOptions){
            .tls = YES,
            .port = 443,
            .host = "example.com"
        });
        printf("%s\n", url.UTF8String);
    }
    return 0;
}
