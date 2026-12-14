cbuffer Parameters : register(b0) {
    uint dimension;
};

StructuredBuffer<float> matrix_a : register(t0);
StructuredBuffer<float> matrix_b : register(t1);
RWStructuredBuffer<float> matrix_c : register(u0);

groupshared float tile_a[16][16];
groupshared float tile_b[16][16];

[numthreads(16, 16, 1)]
void main(uint3 group_id : SV_GroupID, uint3 local_thread_id : SV_GroupThreadID) {
    uint local_x = local_thread_id.x;
    uint local_y = local_thread_id.y;
    uint column = group_id.x * 16u + local_x;
    uint row = group_id.y * 16u + local_y;

    float accumulator = 0.0f;
    uint tile_count = (dimension + 15u) / 16u;

    for (uint tile_index = 0u; tile_index < tile_count; ++tile_index) {
        uint a_column = tile_index * 16u + local_x;
        uint b_row = tile_index * 16u + local_y;

        tile_a[local_y][local_x] =
            (row < dimension && a_column < dimension) ? matrix_a[row * dimension + a_column] : 0.0f;
        tile_b[local_y][local_x] =
            (b_row < dimension && column < dimension) ? matrix_b[b_row * dimension + column] : 0.0f;

        GroupMemoryBarrierWithGroupSync();

        for (uint k = 0u; k < 16u; ++k) {
            accumulator += tile_a[local_y][k] * tile_b[k][local_x];
        }

        GroupMemoryBarrierWithGroupSync();
    }

    if (row < dimension && column < dimension) {
        matrix_c[row * dimension + column] = accumulator;
    }
}
