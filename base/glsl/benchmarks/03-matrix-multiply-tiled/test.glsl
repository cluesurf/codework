#version 450

layout(local_size_x = 16, local_size_y = 16, local_size_z = 1) in;

layout(push_constant) uniform Parameters {
    uint dimension;
} params;

layout(std430, binding = 0) readonly buffer MatrixA {
    float matrix_a[];
};

layout(std430, binding = 1) readonly buffer MatrixB {
    float matrix_b[];
};

layout(std430, binding = 2) readonly buffer MatrixC {
    float matrix_c[];
};

layout(std430, binding = 3) buffer VerificationStatus {
    uint error_count;
};

void main() {
    uint column = gl_GlobalInvocationID.x;
    uint row = gl_GlobalInvocationID.y;
    if (row >= params.dimension || column >= params.dimension) {
        return;
    }

    float reference = 0.0;
    for (uint k = 0u; k < params.dimension; ++k) {
        reference += matrix_a[row * params.dimension + k] * matrix_b[k * params.dimension + column];
    }

    if (abs(matrix_c[row * params.dimension + column] - reference) > 1e-3) {
        atomicAdd(error_count, 1u);
    }
}
