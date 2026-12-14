cbuffer Parameters : register(b0) {
    uint count;
};

StructuredBuffer<float> values : register(t0);
RWStructuredBuffer<float> group_sums : register(u0);

groupshared float scratch[256];

[numthreads(256, 1, 1)]
void main(uint3 group_id : SV_GroupID, uint3 local_thread_id : SV_GroupThreadID) {
    uint local_id = local_thread_id.x;
    uint global_id = group_id.x * 512u + local_id;

    float accumulator = 0.0f;
    if (global_id < count) {
        accumulator += values[global_id];
    }
    if (global_id + 256u < count) {
        accumulator += values[global_id + 256u];
    }
    scratch[local_id] = accumulator;
    GroupMemoryBarrierWithGroupSync();

    for (uint stride = 128u; stride > 0u; stride >>= 1u) {
        if (local_id < stride) {
            scratch[local_id] += scratch[local_id + stride];
        }
        GroupMemoryBarrierWithGroupSync();
    }

    if (local_id == 0u) {
        group_sums[group_id.x] = scratch[0];
    }
}
