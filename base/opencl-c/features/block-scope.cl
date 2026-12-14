static int2 block_scope_demo(void) {
    int total = 10;
    int inner_total = 0;
    {
        int total = 25;
        inner_total = total;
    }
    return (int2)(inner_total, total);
}

__kernel void run_block_scope(__global int2 *out) {
    if (get_global_id(0) == 0) {
        out[0] = block_scope_demo();
    }
}
