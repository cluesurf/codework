#include <math.h>
#include <stdchecked.h>
#include <stdio.h>

typedef struct { double x; double y; } Pair2D;
typedef Pair2D Point2D;

double manhattan(Point2D p) _Checked {
    return fabs(p.x) + fabs(p.y);
}

int main(void) {
    Pair2D raw = { 3.0, 4.0 };
    printf("%.1f\n", manhattan(raw));
    return 0;
}
