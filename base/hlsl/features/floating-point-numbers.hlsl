double circleArea(double radius) {
    return 3.141592653589793 * radius * radius;
}

cbuffer Inputs : register(b0) {
    float zeroValue;
};

RWStructuredBuffer<double> areaOut : register(u0);
RWStructuredBuffer<uint> flagsOut : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    areaOut[0] = circleArea(2.5);
    float infVal = 1.0f / zeroValue;
    float nanVal = zeroValue / zeroValue;
    flagsOut[0] = isinf(infVal) ? 1u : 0u;
    flagsOut[1] = isnan(nanVal) ? 1u : 0u;
}
