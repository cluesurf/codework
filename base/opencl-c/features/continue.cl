static int sum_positive(const int *items, int count) {
    int total = 0;
    for (int i = 0; i < count; ++i) {
        if (items[i] < 0) {
            continue;
        }
        total += items[i];
    }
    return total;
}

__kernel void continue_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int items[5] = {3, -1, 4, -2, 5};
        out[0] = sum_positive(items, 5);
    }
}
