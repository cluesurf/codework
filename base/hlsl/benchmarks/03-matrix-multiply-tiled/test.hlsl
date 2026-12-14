cbuffer Parameters : register(b0) {
    uint dimension;
};

StructuredBuffer<float> matrix_a : register(t0);
StructuredBuffer<float> matrix_b : register(t1);
StructuredBuffer<float> matrix_c : register(t2);
RWStructuredBuffer<uint> error_count : register(u0);

[numthreads(16, 16, 1)]
void main(uint3 dispatch_id : SV_DispatchThreadID) {
    uint column = dispatch_id.x;
    uint row = dispatch_id.y;
    if (row >= dimension || column >= dimension) {
        return;
    }

    float reference = 0.0f;
    for (uint k = 0u; k < dimension; ++k) {
        reference += matrix_a[row * dimension + k] * matrix_b[k * dimension + column];
    }

    if (abs(matrix_c[row * dimension + column] - reference) > 1e-3f) {
        InterlockedAdd(error_count[0], 1u);
    }
}
