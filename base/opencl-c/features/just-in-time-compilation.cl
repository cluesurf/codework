// OpenCL runtime drivers JIT-compile this kernel to native device code at load time.
static long sum_step(int n) {
    long total = 0L;
    for (int i = 1; i <= n; ++i) {
        total += (long)i;
    }
    return total;
}

__kernel void jit_sum_demo(const int n, __global long *out) {
    if (get_global_id(0) == 0) {
        out[0] = sum_step(n);
    }
}
