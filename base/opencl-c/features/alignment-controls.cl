struct __attribute__((aligned(64))) CacheLineCounter {
    long count;
};

__kernel void alignment_controls_demo(__global ulong *out) {
    if (get_global_id(0) == 0) {
        struct CacheLineCounter counter = {0L};
        out[0] = (ulong)_Alignof(struct CacheLineCounter);
        out[1] = ((ulong)&counter) % 64ul;
    }
}
