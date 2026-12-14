// HLSL 2021 (-HV 2021) non-type template parameters track fixed sizes statically.
template<typename T, uint N>
struct FixedVec {
    T data[N];

    uint len() {
        return N;
    }

    T head() {
        return data[0];
    }
};

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    FixedVec<int, 3> vec;
    vec.data[0] = 1;
    vec.data[1] = 2;
    vec.data[2] = 3;
    results[0] = (int)vec.len();
    results[1] = vec.head();
}
