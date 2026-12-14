#pragma once

__global__ void parallel_reduction_kernel(
    int count,
    const float *input,
    float *block_sums
) {
    extern __shared__ float scratch[];

    unsigned int local_id = threadIdx.x;
    unsigned int global_id = blockIdx.x * blockDim.x * 2 + local_id;

    float accumulator = 0.0f;
    if (global_id < static_cast<unsigned int>(count)) {
        accumulator += input[global_id];
    }
    if (global_id + blockDim.x < static_cast<unsigned int>(count)) {
        accumulator += input[global_id + blockDim.x];
    }
    scratch[local_id] = accumulator;
    __syncthreads();

    for (unsigned int stride = blockDim.x / 2; stride > 0; stride >>= 1) {
        if (local_id < stride) {
            scratch[local_id] += scratch[local_id + stride];
        }
        __syncthreads();
    }

    if (local_id == 0) {
        block_sums[blockIdx.x] = scratch[0];
    }
}
