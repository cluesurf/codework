__kernel void neighbor_sum(
    __global const int *input,
    __global int *output
) {
    __local int buf[4];
    size_t tid = get_local_id(0);
    buf[tid] = input[tid];
    work_group_barrier(CLK_LOCAL_MEM_FENCE);
    output[tid] = buf[(tid + 1) % 4] + buf[tid];
}
