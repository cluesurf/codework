static int count_digits(int n) {
    int digits = 0;
    do {
        digits += 1;
        n /= 10;
    } while (n > 0);
    return digits;
}

__kernel void posttest_loops_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        out[0] = count_digits(0);
        out[1] = count_digits(4096);
    }
}
