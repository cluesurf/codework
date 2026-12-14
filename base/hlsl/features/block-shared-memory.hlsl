StructuredBuffer<int> input : register(t0);
RWStructuredBuffer<int> output : register(u0);
groupshared int scratch[4];

[numthreads(4, 1, 1)]
void reverseBlock(uint3 localId : SV_GroupThreadID) {
    uint tid = localId.x;
    scratch[tid] = input[tid];
    GroupMemoryBarrierWithGroupSync();
    output[tid] = scratch[3u - tid];
}
