cbuffer Parameters : register(b0) {
    uint group_count;
    float expected_total;
};

StructuredBuffer<float> group_sums : register(t0);
RWStructuredBuffer<uint> passed : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 dispatch_id : SV_DispatchThreadID) {
    if (dispatch_id.x == 0u) {
        float total = 0.0f;
        for (uint i = 0u; i < group_count; ++i) {
            total += group_sums[i];
        }
        passed[0] = (abs(total - expected_total) <= 1e-2f) ? 1u : 0u;
    }
}
