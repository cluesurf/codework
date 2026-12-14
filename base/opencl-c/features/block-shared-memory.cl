__kernel void reverse_block(
    __global const int *input,
    __global int *output
) {
    __local int scratch[4];
    size_t tid = get_local_id(0);
    scratch[tid] = input[tid];
    barrier(CLK_LOCAL_MEM_FENCE);
    output[tid] = scratch[3 - tid];
}
