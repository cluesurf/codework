#include "code.cl"

__kernel void verify_vector_saxpy(
    const int count,
    const float alpha,
    __global const float *input_x,
    __global const float *initial_y,
    __global const float *actual_y,
    __global volatile int *error_count
) {
    size_t index = get_global_id(0);
    if (index < (size_t)count) {
        float expected = alpha * input_x[index] + initial_y[index];
        if (fabs(actual_y[index] - expected) > 1e-4f) {
            atomic_inc(error_count);
        }
    }
}
