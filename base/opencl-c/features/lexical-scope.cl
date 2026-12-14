__constant int base = 10;

static int add_base(int x) {
    return x + base;
}

__kernel void lexical_scope_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int base = 100;
        (void)base;
        out[0] = add_base(5);
    }
}
