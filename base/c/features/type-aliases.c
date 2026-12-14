#include <math.h>
#include <stdio.h>

struct FloatPair {
    double x;
    double y;
};

typedef struct FloatPair Point2D;

static double manhattan(Point2D point) {
    return fabs(point.x) + fabs(point.y);
}

int main(void) {
    struct FloatPair pair = {3.0, 4.0};
    printf("%.1f\n", manhattan(pair));
    return 0;
}
