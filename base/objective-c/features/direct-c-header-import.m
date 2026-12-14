#import <Foundation/Foundation.h>
#import <math.h>

#define SCALE 2

typedef struct {
    double x;
    double y;
} Vec2;

int main(void) {
    @autoreleasepool {
        Vec2 vector = { 3.0 * SCALE, 4.0 * SCALE };
        printf("%.1f %d (%.0f, %.0f)\n", sqrt(81.0), SCALE, vector.x, vector.y);
    }
    return 0;
}
