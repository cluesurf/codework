#define INFIX(left, fn, right) fn((left), (right))

static bool divides(int a, int b) {
    return (b % a) == 0;
}

__kernel void infix_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        bool three_divides_twelve = INFIX(3, divides, 12);
        bool five_divides_twelve = INFIX(5, divides, 12);
        out[0] = three_divides_twelve ? 1 : 0;
        out[1] = five_divides_twelve ? 1 : 0;
    }
}
