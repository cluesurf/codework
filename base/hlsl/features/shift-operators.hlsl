RWStructuredBuffer<int> signedOut : register(u0);
RWStructuredBuffer<uint> unsignedOut : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int leftShifted = 3 << 2;
    int arithmeticRight = (-16) >> 2;
    uint logicalRight = asuint(-16) >> 2u;

    signedOut[0] = leftShifted;
    signedOut[1] = arithmeticRight;
    unsignedOut[0] = logicalRight;
}
