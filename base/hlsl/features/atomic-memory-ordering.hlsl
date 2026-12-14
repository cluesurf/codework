globallycoherent RWStructuredBuffer<uint> payload : register(u0);
globallycoherent RWStructuredBuffer<uint> ready : register(u1);
RWStructuredBuffer<uint> observed : register(u2);

[numthreads(2, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    if (id.x == 0u) {
        payload[0] = 42u;
        DeviceMemoryBarrier();
        uint previous;
        InterlockedExchange(ready[0], 1u, previous);
    } else {
        uint flag = 0u;
        while (flag == 0u) {
            InterlockedCompareExchange(ready[0], 1u, 1u, flag);
        }
        DeviceMemoryBarrier();
        observed[0] = payload[0];
    }
}
