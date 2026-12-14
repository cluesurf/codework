#version 450

layout(local_size_x = 16, local_size_y = 16, local_size_z = 1) in;

layout(push_constant) uniform Parameters {
    int width;
    int height;
} params;

layout(std430, binding = 0) readonly buffer InputImage {
    float input_image[];
};

layout(std430, binding = 1) readonly buffer OutputMagnitude {
    float output_magnitude[];
};

layout(std430, binding = 2) buffer VerificationStatus {
    uint error_count;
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

    float gx =
        -sample_clamped(x - 1, y - 1) + sample_clamped(x + 1, y - 1)
        - 2.0 * sample_clamped(x - 1, y) + 2.0 * sample_clamped(x + 1, y)
        - sample_clamped(x - 1, y + 1) + sample_clamped(x + 1, y + 1);
    float gy =
        -sample_clamped(x - 1, y - 1) - 2.0 * sample_clamped(x, y - 1)
        - sample_clamped(x + 1, y - 1) + sample_clamped(x - 1, y + 1)
        + 2.0 * sample_clamped(x, y + 1) + sample_clamped(x + 1, y + 1);
    float expected = sqrt(gx * gx + gy * gy);

    if (abs(output_magnitude[y * params.width + x] - expected) > 1e-4) {
        atomicAdd(error_count, 1u);
    }
}
