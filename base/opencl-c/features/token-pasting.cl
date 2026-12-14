#define DECLARE_COUNTER(name) int counter_##name = 0

__kernel void token_pasting_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        DECLARE_COUNTER(hits);
        counter_hits += 1;
        out[0] = counter_hits;
    }
}
