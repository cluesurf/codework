static __constant char *classify(int temp) {
    __constant char *const tier =
        (temp >= 30) ? "hot" : (temp >= 15) ? "mild" : "cold";
    return tier;
}

__kernel void conditional_expr_demo(void) {
    if (get_global_id(0) == 0) {
        printf("%s %s %s\n", classify(32), classify(20), classify(5));
    }
}
