[[vk::binding(0, 0)]] StructuredBuffer<int> inputBuffer : register(t0, space0);
[[vk::binding(1, 0)]] RWStructuredBuffer<int> outputBuffer : register(u0, space0);

[numthreads(64, 1, 1)]
void main(uint3 dispatchId : SV_DispatchThreadID) {
    uint idx = dispatchId.x;
    outputBuffer[idx] = inputBuffer[idx] * 2;
}
