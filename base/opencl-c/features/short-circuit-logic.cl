static bool safe_divides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

static bool probe_side_effect(int *probe_count) {
    *probe_count += 1;
    return true;
}

__kernel void short_circuit_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int probe_count = 0;
        bool div_ok = safe_divides(0, 10);
        bool short_or = true || probe_side_effect(&probe_count);
        out[0] = div_ok ? 1 : 0;
        out[1] = short_or ? 1 : 0;
        out[2] = probe_count;
    }
}
