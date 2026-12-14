#version 460 core

layout(local_size_x = 4) in;
layout(binding = 0) uniform BiasUniform {
    float bias;
};
layout(std430, binding = 1) buffer GlobalValues {
    float values[];
};
shared float tile[4];

void main() {
    uint tid = gl_LocalInvocationID.x;
    tile[tid] = values[tid] + bias;
    barrier();
    values[tid] = tile[tid];
}
