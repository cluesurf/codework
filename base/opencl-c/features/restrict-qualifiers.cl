__kernel void add_scaled(
    __global int *restrict output,
    __global const int *restrict input,
    const int scale,
    const int length
) {
    int i = (int)get_global_id(0);
    if (i < length) {
        output[i] += input[i] * scale;
    }
}
