cbuffer Parameters : register(b0) {
    int width;
    int height;
};

StructuredBuffer<float> input_image : register(t0);
RWStructuredBuffer<float> output_magnitude : register(u0);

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

    float top_left = sample_clamped(x - 1, y - 1);
    float top_mid = sample_clamped(x, y - 1);
    float top_right = sample_clamped(x + 1, y - 1);
    float mid_left = sample_clamped(x - 1, y);
    float mid_right = sample_clamped(x + 1, y);
    float bottom_left = sample_clamped(x - 1, y + 1);
    float bottom_mid = sample_clamped(x, y + 1);
    float bottom_right = sample_clamped(x + 1, y + 1);

    float gradient_x =
        -top_left + top_right - 2.0f * mid_left + 2.0f * mid_right - bottom_left + bottom_right;
    float gradient_y =
        -top_left - 2.0f * top_mid - top_right + bottom_left + 2.0f * bottom_mid + bottom_right;

    output_magnitude[y * width + x] = sqrt(gradient_x * gradient_x + gradient_y * gradient_y);
}
