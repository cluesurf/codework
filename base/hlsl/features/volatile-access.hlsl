// globallycoherent UAV accesses with explicit device memory barriers prevent coalescing.
globallycoherent RWByteAddressBuffer statusRegister : register(u0);
RWStructuredBuffer<uint> reads : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    statusRegister.Store(0u, 0x1u);
    DeviceMemoryBarrier();
    statusRegister.Store(0u, 0x2u);
    DeviceMemoryBarrier();

    uint firstRead = statusRegister.Load(0u);
    DeviceMemoryBarrier();
    uint secondRead = statusRegister.Load(0u);
    reads[0] = firstRead;
    reads[1] = secondRead;
}
