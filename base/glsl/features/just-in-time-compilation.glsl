#version 460 core
#extension GL_ARB_gpu_shader_int64 : require
// GPU drivers JIT-compile GLSL/SPIR-V shaders to native device ISA at runtime
layout(local_size_x = 1) in;
layout(std430, binding = 0) writeonly buffer Out {
    uint64_t total;
};

uint64_t sumStep(uint n) {
    uint64_t acc = uint64_t(0);
    for (uint i = 1u; i <= n; i++) {
        acc += uint64_t(i);
    }
    return acc;
}

void main() {
    total = sumStep(100000u); // 5000050000
}
