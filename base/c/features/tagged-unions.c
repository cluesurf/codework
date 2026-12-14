#include <stdio.h>

typedef enum { SHAPE_CIRCLE, SHAPE_RECT } ShapeTag;

typedef struct {
    ShapeTag tag;
    union {
        double radius;
        struct { double width; double height; } rect;
    };
} Shape;

static double area(Shape shape) {
    switch (shape.tag) {
        case SHAPE_CIRCLE:
            return 3.141592653589793 * shape.radius * shape.radius;
        case SHAPE_RECT:
            return shape.rect.width * shape.rect.height;
    }
    return 0.0;
}

int main(void) {
    Shape circle = {.tag = SHAPE_CIRCLE, .radius = 2.0};
    Shape rect = {.tag = SHAPE_RECT, .rect = {3.0, 4.0}};
    printf("%.5f %.1f\n", area(circle), area(rect));
    return 0;
}
