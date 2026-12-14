#version 460 core

layout(local_size_x = 4) in;
layout(std430, binding = 0) readonly buffer InBuf { int inputData[4]; };
layout(std430, binding = 1) writeonly buffer OutBuf { int outputData[4]; };
shared int scratch[4];

void main() {
    uint tid = gl_LocalInvocationID.x;
    scratch[tid] = inputData[tid];
    barrier();
    outputData[tid] = scratch[3u - tid]; // [10,20,30,40] -> [40,30,20,10]
}
