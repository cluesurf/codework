__kernel void parallel_square(
    __global const int *xs,
    __global int *ys,
    const int count
) {
    size_t index = get_global_id(0);
    if (index < (size_t)count) {
        int value = xs[index];
        ys[index] = value * value;
    }
}
