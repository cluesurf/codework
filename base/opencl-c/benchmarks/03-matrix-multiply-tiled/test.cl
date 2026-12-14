#include "code.cl"

__kernel void verify_matrix_multiply_tiled(
    const int dimension,
    __global const float *matrix_a,
    __global const float *matrix_b,
    __global const float *matrix_c,
    __global volatile int *error_count
) {
    int column = (int)get_global_id(0);
    int row = (int)get_global_id(1);
    if (row >= dimension || column >= dimension) {
        return;
    }

    float reference = 0.0f;
    for (int k = 0; k < dimension; ++k) {
        reference += matrix_a[row * dimension + k] * matrix_b[k * dimension + column];
    }

    if (fabs(matrix_c[row * dimension + column] - reference) > 1e-3f) {
        atomic_inc(error_count);
    }
}
