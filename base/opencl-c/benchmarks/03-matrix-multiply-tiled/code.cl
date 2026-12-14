#define TILE_DIMENSION 16

__kernel void matrix_multiply_tiled(
    const int dimension,
    __global const float *matrix_a,
    __global const float *matrix_b,
    __global float *matrix_c
) {
    __local float tile_a[TILE_DIMENSION][TILE_DIMENSION];
    __local float tile_b[TILE_DIMENSION][TILE_DIMENSION];

    int local_x = (int)get_local_id(0);
    int local_y = (int)get_local_id(1);
    int column = (int)get_group_id(0) * TILE_DIMENSION + local_x;
    int row = (int)get_group_id(1) * TILE_DIMENSION + local_y;

    float accumulator = 0.0f;
    int tile_count = (dimension + TILE_DIMENSION - 1) / TILE_DIMENSION;

    for (int tile_index = 0; tile_index < tile_count; ++tile_index) {
        int a_column = tile_index * TILE_DIMENSION + local_x;
        int b_row = tile_index * TILE_DIMENSION + local_y;

        tile_a[local_y][local_x] =
            (row < dimension && a_column < dimension) ? matrix_a[row * dimension + a_column] : 0.0f;
        tile_b[local_y][local_x] =
            (b_row < dimension && column < dimension) ? matrix_b[b_row * dimension + column] : 0.0f;

        barrier(CLK_LOCAL_MEM_FENCE);

        for (int k = 0; k < TILE_DIMENSION; ++k) {
            accumulator += tile_a[local_y][k] * tile_b[k][local_x];
        }

        barrier(CLK_LOCAL_MEM_FENCE);
    }

    if (row < dimension && column < dimension) {
        matrix_c[row * dimension + column] = accumulator;
    }
}
