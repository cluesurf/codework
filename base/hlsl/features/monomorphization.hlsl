// HLSL 2021 (-HV 2021) monomorphizes each template instantiation into concrete code.
template<typename T>
T addPair(T left, T right) {
    return left + right;
}

RWStructuredBuffer<int> intOut : register(u0);
RWStructuredBuffer<double> doubleOut : register(u1);
RWStructuredBuffer<uint> sizeOut : register(u2);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int sumInt = addPair<int>(4, 7);
    double sumDouble = addPair<double>(1.5, 3.0);
    intOut[0] = sumInt;
    doubleOut[0] = sumDouble;
    sizeOut[0] = sizeof(sumInt);
    sizeOut[1] = sizeof(sumDouble);
}
