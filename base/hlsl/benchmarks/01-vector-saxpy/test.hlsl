cbuffer Parameters : register(b0) {
    uint count;
    float alpha;
};

StructuredBuffer<float> input_x : register(t0);
StructuredBuffer<float> initial_y : register(t1);
StructuredBuffer<float> actual_y : register(t2);
RWStructuredBuffer<uint> error_count : register(u0);

[numthreads(256, 1, 1)]
void main(uint3 dispatch_id : SV_DispatchThreadID) {
    uint index = dispatch_id.x;
    if (index < count) {
        float expected = alpha * input_x[index] + initial_y[index];
        if (abs(actual_y[index] - expected) > 1e-4f) {
            InterlockedAdd(error_count[0], 1u);
        }
    }
}
