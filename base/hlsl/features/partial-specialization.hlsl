// HLSL 2021 (-HV 2021) struct template specialization distinguishes wrapped types.
template<typename T>
struct Handle {
    T value;
};

template<typename T>
struct TypeLabel {
    static uint kind() {
        return 0u; // value
    }
};

template<typename T>
struct TypeLabel<Handle<T> > {
    static uint kind() {
        return 1u; // handle
    }
};

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = TypeLabel<int>::kind();
    results[1] = TypeLabel<Handle<int> >::kind();
}
