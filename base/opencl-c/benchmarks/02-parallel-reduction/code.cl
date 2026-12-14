__kernel void parallel_reduction(
    const int count,
    __global const float *input,
    __global float *group_sums,
    __local float *scratch
) {
    size_t local_id = get_local_id(0);
    size_t local_size = get_local_size(0);
    size_t group_id = get_group_id(0);
    size_t global_id = group_id * local_size * 2 + local_id;

    float accumulator = 0.0f;
    if (global_id < (size_t)count) {
        accumulator += input[global_id];
    }
    if (global_id + local_size < (size_t)count) {
        accumulator += input[global_id + local_size];
    }
    scratch[local_id] = accumulator;
    barrier(CLK_LOCAL_MEM_FENCE);

    for (size_t stride = local_size >> 1; stride > 0; stride >>= 1) {
        if (local_id < stride) {
            scratch[local_id] += scratch[local_id + stride];
        }
        barrier(CLK_LOCAL_MEM_FENCE);
    }

    if (local_id == 0) {
        group_sums[group_id] = scratch[0];
    }
}
