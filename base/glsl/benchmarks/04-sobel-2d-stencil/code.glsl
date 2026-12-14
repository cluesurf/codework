#version 450

layout(local_size_x = 16, local_size_y = 16, local_size_z = 1) in;

layout(push_constant) uniform Parameters {
    int width;
    int height;
} params;

layout(std430, binding = 0) readonly buffer InputImage {
    float input_image[];
};

layout(std430, binding = 1) writeonly buffer OutputMagnitude {
    float output_magnitude[];
};

float sample_clamped(int x, int y) {
    int cx = clamp(x, 0, params.width - 1);
    int cy = clamp(y, 0, params.height - 1);
    return input_image[cy * params.width + cx];
}

void main() {
    int x = int(gl_GlobalInvocationID.x);
    int y = int(gl_GlobalInvocationID.y);
    if (x >= params.width || y >= params.height) {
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
        -top_left + top_right - 2.0 * mid_left + 2.0 * mid_right - bottom_left + bottom_right;
    float gradient_y =
        -top_left - 2.0 * top_mid - top_right + bottom_left + 2.0 * bottom_mid + bottom_right;

    output_magnitude[y * params.width + x] = sqrt(gradient_x * gradient_x + gradient_y * gradient_y);
}
