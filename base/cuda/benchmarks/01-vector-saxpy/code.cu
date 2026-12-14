#pragma once

__global__ void vector_saxpy_kernel(
    int count,
    float alpha,
    const float *input_x,
    float *output_y
) {
    int index = blockIdx.x * blockDim.x + threadIdx.x;
    if (index < count) {
        output_y[index] = alpha * input_x[index] + output_y[index];
    }
}
