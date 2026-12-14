cbuffer Parameters : register(b0) {
    int width;
    int height;
};

StructuredBuffer<float> input_image : register(t0);
StructuredBuffer<float> output_magnitude : register(t1);
RWStructuredBuffer<uint> error_count : register(u0);

float sample_clamped(int x, int y) {
    int cx = clamp(x, 0, width - 1);
    int cy = clamp(y, 0, height - 1);
    return input_image[cy * width + cx];
}

[numthreads(16, 16, 1)]
void main(uint3 dispatch_id : SV_DispatchThreadID) {
    int x = (int)dispatch_id.x;
    int y = (int)dispatch_id.y;
    if (x >= width || y >= height) {
        return;
    }

    float gx =
        -sample_clamped(x - 1, y - 1) + sample_clamped(x + 1, y - 1)
        - 2.0f * sample_clamped(x - 1, y) + 2.0f * sample_clamped(x + 1, y)
        - sample_clamped(x - 1, y + 1) + sample_clamped(x + 1, y + 1);
    float gy =
        -sample_clamped(x - 1, y - 1) - 2.0f * sample_clamped(x, y - 1)
        - sample_clamped(x + 1, y - 1) + sample_clamped(x - 1, y + 1)
        + 2.0f * sample_clamped(x, y + 1) + sample_clamped(x + 1, y + 1);
    float expected = sqrt(gx * gx + gy * gy);

    if (abs(output_magnitude[y * width + x] - expected) > 1e-4f) {
        InterlockedAdd(error_count[0], 1u);
    }
}
