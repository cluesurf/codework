__kernel void vector_saxpy(
    const int count,
    const float alpha,
    __global const float *input_x,
    __global float *output_y
) {
    size_t index = get_global_id(0);
    if (index < (size_t)count) {
        output_y[index] = alpha * input_x[index] + output_y[index];
    }
}
