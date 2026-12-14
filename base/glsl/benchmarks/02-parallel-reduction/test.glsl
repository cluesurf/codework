#version 450

layout(local_size_x = 1, local_size_y = 1, local_size_z = 1) in;

layout(push_constant) uniform Parameters {
    uint group_count;
    float expected_total;
} params;

layout(std430, binding = 0) readonly buffer GroupSums {
    float group_sums[];
};

layout(std430, binding = 1) writeonly buffer VerificationResult {
    uint passed;
    float computed_total;
};

void main() {
    float total = 0.0;
    for (uint i = 0u; i < params.group_count; ++i) {
        total += group_sums[i];
    }
    computed_total = total;
    passed = (abs(total - params.expected_total) <= 1e-2) ? 1u : 0u;
}
