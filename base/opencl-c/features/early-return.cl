static int first_even(const int *nums, int count) {
    for (int i = 0; i < count; ++i) {
        if (nums[i] % 2 == 0) {
            return nums[i];
        }
    }
    return -1;
}

__kernel void early_return_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int a[4] = {1, 3, 8, 10};
        int b[3] = {1, 3, 5};
        out[0] = first_even(a, 4);
        out[1] = first_even(b, 3);
    }
}
