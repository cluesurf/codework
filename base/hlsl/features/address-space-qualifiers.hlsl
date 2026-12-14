cbuffer UniformParams : register(b0) {
    int bias;
};

RWStructuredBuffer<int> values : register(u0);
groupshared int tile[4];

[numthreads(4, 1, 1)]
void addBias(uint3 localId : SV_GroupThreadID) {
    uint i = localId.x;
    tile[i] = values[i] + bias;
    GroupMemoryBarrierWithGroupSync();
    values[i] = tile[i];
}
