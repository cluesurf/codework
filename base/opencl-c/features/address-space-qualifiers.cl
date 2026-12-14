__kernel void add_bias(
    __constant int *bias,
    __global int *values
) {
    __local int tile[4];
    size_t tid = get_local_id(0);
    tile[tid] = values[tid] + bias[0];
    barrier(CLK_LOCAL_MEM_FENCE);
    values[tid] = tile[tid];
}
