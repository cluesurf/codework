#version 460 core

layout(local_size_x = 64) in;
layout(set = 0, binding = 0, std430) readonly buffer InputBuf {
    float values[];
} src;
layout(set = 0, binding = 1, std430) writeonly buffer OutputBuf {
    float values[];
} dst;

void main() {
    uint idx = gl_GlobalInvocationID.x;
    dst.values[idx] = src.values[idx] * 2.0;
}
