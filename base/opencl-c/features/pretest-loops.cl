static int halvings(int n) {
    int steps = 0;
    while (n > 1) {
        n /= 2;
        steps += 1;
    }
    return steps;
}

__kernel void pretest_loops_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        out[0] = halvings(16);
        out[1] = halvings(1);
    }
}
