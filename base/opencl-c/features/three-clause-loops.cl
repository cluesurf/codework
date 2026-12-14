static int sum_powers_below(int limit) {
    int total = 0;
    for (int x = 1; x < limit; x *= 2) {
        total += x;
    }
    return total;
}

__kernel void three_clause_loops_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        out[0] = sum_powers_below(100);
        out[1] = sum_powers_below(10);
    }
}
