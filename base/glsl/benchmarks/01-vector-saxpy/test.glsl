#version 450

layout(local_size_x = 256, local_size_y = 1, local_size_z = 1) in;

layout(push_constant) uniform Parameters {
    uint count;
    float alpha;
} params;

layout(std430, binding = 0) readonly buffer InputX {
    float input_x[];
};

layout(std430, binding = 1) readonly buffer InitialY {
    float initial_y[];
};

layout(std430, binding = 2) readonly buffer ActualY {
    float actual_y[];
};

layout(std430, binding = 3) buffer VerificationStatus {
    uint error_count;
};

void main() {
    uint index = gl_GlobalInvocationID.x;
    if (index < params.count) {
        float expected = params.alpha * input_x[index] + initial_y[index];
        if (abs(actual_y[index] - expected) > 1e-4) {
            atomicAdd(error_count, 1u);
        }
    }
}
