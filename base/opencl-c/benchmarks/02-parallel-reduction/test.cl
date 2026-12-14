#include "code.cl"

__kernel void verify_parallel_reduction(
    const int group_count,
    __global const float *group_sums,
    const float expected_total,
    __global int *passed
) {
    if (get_global_id(0) == 0) {
        float total = 0.0f;
        for (int i = 0; i < group_count; ++i) {
            total += group_sums[i];
        }
        passed[0] = (fabs(total - expected_total) <= 1e-2f) ? 1 : 0;
    }
}
