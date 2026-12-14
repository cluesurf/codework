#include <stdio.h>

enum ShapeKind { SHAPE_CIRCLE, SHAPE_RECTANGLE };

struct Shape {
    enum ShapeKind kind;
    union {
        double radius;
        struct { double width; double height; } rect;
    } data;
};

static double area(struct Shape s) {
    if (s.kind == SHAPE_CIRCLE) return 3.141592653589793 * s.data.radius * s.data.radius;
    return s.data.rect.width * s.data.rect.height;
}

int main(void) {
    struct Shape c = {SHAPE_CIRCLE, {.radius = 2.0}};
    struct Shape r = {SHAPE_RECTANGLE, {.rect = {3.0, 4.0}}};
    printf("%.5f %.1f\n", area(c), area(r));
    return 0;
}
