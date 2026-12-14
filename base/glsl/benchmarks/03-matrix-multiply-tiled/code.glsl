#version 450

layout(local_size_x = 16, local_size_y = 16, local_size_z = 1) in;

layout(push_constant) uniform Parameters {
    uint dimension;
} params;

layout(std430, binding = 0) readonly buffer MatrixA {
    float matrix_a[];
};

layout(std430, binding = 1) readonly buffer MatrixB {
    float matrix_b[];
};

layout(std430, binding = 2) writeonly buffer MatrixC {
    float matrix_c[];
};

shared float tile_a[16][16];
shared float tile_b[16][16];

void main() {
    uint local_x = gl_LocalInvocationID.x;
    uint local_y = gl_LocalInvocationID.y;
    uint column = gl_WorkGroupID.x * 16u + local_x;
    uint row = gl_WorkGroupID.y * 16u + local_y;

    float accumulator = 0.0;
    uint tile_count = (params.dimension + 15u) / 16u;

    for (uint tile_index = 0u; tile_index < tile_count; ++tile_index) {
        uint a_column = tile_index * 16u + local_x;
        uint b_row = tile_index * 16u + local_y;

        tile_a[local_y][local_x] =
            (row < params.dimension && a_column < params.dimension)
                ? matrix_a[row * params.dimension + a_column]
                : 0.0;
        tile_b[local_y][local_x] =
            (b_row < params.dimension && column < params.dimension)
                ? matrix_b[b_row * params.dimension + column]
                : 0.0;

        barrier();

        for (uint k = 0u; k < 16u; ++k) {
            accumulator += tile_a[local_y][k] * tile_b[k][local_x];
        }

        barrier();
    }

    if (row < params.dimension && column < params.dimension) {
        matrix_c[row * params.dimension + column] = accumulator;
    }
}
