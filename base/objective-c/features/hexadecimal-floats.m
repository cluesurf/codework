#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        double exactHalfPlus = 0x1.8p-1;
        double sixteen = 0x1.0p4;
        BOOL matches = (exactHalfPlus == 0.75);
        printf("%.2f %.1f matches=%s\n", exactHalfPlus, sixteen, matches ? "YES" : "NO");
    }
    return 0;
}
