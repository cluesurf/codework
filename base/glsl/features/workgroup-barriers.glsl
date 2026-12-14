#version 460 core

layout(local_size_x = 4) in;
layout(std430, binding = 0) readonly buffer InBuf { float inputData[4]; };
layout(std430, binding = 1) writeonly buffer OutBuf { float outputData[4]; };
shared float buf[4];

void main() {
    uint tid = gl_LocalInvocationID.x;
    buf[tid] = inputData[tid];
    memoryBarrierShared();
    barrier();
    outputData[tid] = buf[(tid + 1u) % 4u] + buf[tid];
}
