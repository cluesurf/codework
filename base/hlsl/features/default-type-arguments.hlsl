// HLSL 2021 (-HV 2021) default template type arguments.
template<typename T = float>
struct Container {
    T value;
};

RWStructuredBuffer<float> floatOut : register(u0);
RWStructuredBuffer<int> intOut : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    Container<> ready = { 1.5f };
    Container<int> answer = { 42 };
    floatOut[0] = ready.value;
    intOut[0] = answer.value;
}
