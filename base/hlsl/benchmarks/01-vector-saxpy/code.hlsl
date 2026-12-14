cbuffer Parameters : register(b0) {
    uint count;
    float alpha;
};

StructuredBuffer<float> input_x : register(t0);
RWStructuredBuffer<float> output_y : register(u0);

[numthreads(256, 1, 1)]
void main(uint3 dispatch_id : SV_DispatchThreadID) {
    uint index = dispatch_id.x;
    if (index < count) {
        output_y[index] = alpha * input_x[index] + output_y[index];
    }
}
