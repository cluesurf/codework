#define SHOW_EXPR(expr) printf("%s = %d\n", #expr, (expr))

__kernel void stringification_demo(void) {
    if (get_global_id(0) == 0) {
        SHOW_EXPR(2 + 3);
        SHOW_EXPR(4 * 5);
    }
}
