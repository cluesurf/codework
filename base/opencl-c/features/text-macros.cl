#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

__kernel void text_macros_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        out[0] = MAX_VALUE(10, 25);
        out[1] = MAX_VALUE(3 + 4, 6);
    }
}
