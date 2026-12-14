static int sum_non_zero(const int *items, int count) {
    int total = 0;
    for (int i = 0; i < count; ++i) {
        if (items[i] == 0)
            ;
        else {
            total += items[i];
        }
    }
    return total;
}

__kernel void sum_non_zero_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int mixed[4] = {0, 4, 0, 6};
        int zeros[2] = {0, 0};
        out[0] = sum_non_zero(mixed, 4);
        out[1] = sum_non_zero(zeros, 2);
    }
}
