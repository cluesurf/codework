StructuredBuffer<int> input : register(t0);
RWStructuredBuffer<int> output : register(u0);
groupshared int buf[4];

[numthreads(4, 1, 1)]
void neighborSum(uint3 localId : SV_GroupThreadID) {
    uint tid = localId.x;
    buf[tid] = input[tid];
    GroupMemoryBarrierWithGroupSync();
    output[tid] = buf[(tid + 1u) % 4u] + buf[tid];
}
