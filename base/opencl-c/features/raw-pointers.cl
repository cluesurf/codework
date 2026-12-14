__kernel void raw_pointers_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int count = 10;
        int *ptr = &count;
        *ptr = 25;
        out[0] = count;
    }
}
