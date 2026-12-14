// Shader Model 6.0 wave intrinsics exchange values directly across lane registers.
int sumSubgroup4(int laneValue) {
    uint lane = WaveGetLaneIndex();
    laneValue += WaveReadLaneAt(laneValue, lane + 2u);
    laneValue += WaveReadLaneAt(laneValue, lane + 1u);
    return laneValue;
}

RWStructuredBuffer<int> resultOut : register(u0);

[numthreads(4, 1, 1)]
void main(uint3 tid : SV_GroupThreadID) {
    int total = sumSubgroup4((int)tid.x + 1);
    if (tid.x == 0u) {
        resultOut[0] = total;
    }
}
