#pragma once

constexpr int TILE_DIMENSION = 16;

__global__ void matrix_multiply_tiled_kernel(
    int dimension,
    const float *matrix_a,
    const float *matrix_b,
    float *matrix_c
) {
    __shared__ float tile_a[TILE_DIMENSION][TILE_DIMENSION];
    __shared__ float tile_b[TILE_DIMENSION][TILE_DIMENSION];

    int row = blockIdx.y * TILE_DIMENSION + threadIdx.y;
    int column = blockIdx.x * TILE_DIMENSION + threadIdx.x;

    float accumulator = 0.0f;
    int tile_count = (dimension + TILE_DIMENSION - 1) / TILE_DIMENSION;

    for (int tile_index = 0; tile_index < tile_count; ++tile_index) {
        int a_column = tile_index * TILE_DIMENSION + threadIdx.x;
        int b_row = tile_index * TILE_DIMENSION + threadIdx.y;

        tile_a[threadIdx.y][threadIdx.x] =
            (row < dimension && a_column < dimension) ? matrix_a[row * dimension + a_column] : 0.0f;
        tile_b[threadIdx.y][threadIdx.x] =
            (b_row < dimension && column < dimension) ? matrix_b[b_row * dimension + column] : 0.0f;

        __syncthreads();

        for (int k = 0; k < TILE_DIMENSION; ++k) {
            accumulator += tile_a[threadIdx.y][k] * tile_b[k][threadIdx.x];
        }

        __syncthreads();
    }

    if (row < dimension && column < dimension) {
        matrix_c[row * dimension + column] = accumulator;
    }
}
