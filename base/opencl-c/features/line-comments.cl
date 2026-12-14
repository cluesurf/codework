// Doubles an integer by multiplying it by two.
static int double_value(int n) {
    return 2 * n; // Multiply input by 2 before returning.
}

__kernel void line_comments_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        out[0] = double_value(6);
        out[1] = double_value(-3);
    }
}
