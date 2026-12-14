#version 450

layout(local_size_x = 256, local_size_y = 1, local_size_z = 1) in;

layout(push_constant) uniform Parameters {
    uint count;
} params;

layout(std430, binding = 0) readonly buffer InputBuffer {
    float values[];
};

layout(std430, binding = 1) writeonly buffer GroupSums {
    float group_sums[];
};

shared float scratch[256];

void main() {
    uint local_id = gl_LocalInvocationID.x;
    uint global_id = gl_WorkGroupID.x * 512u + local_id;

    float accumulator = 0.0;
    if (global_id < params.count) {
        accumulator += values[global_id];
    }
    if (global_id + 256u < params.count) {
        accumulator += values[global_id + 256u];
    }
    scratch[local_id] = accumulator;
    barrier();

    for (uint stride = 128u; stride > 0u; stride >>= 1u) {
        if (local_id < stride) {
            scratch[local_id] += scratch[local_id + stride];
        }
        barrier();
    }

    if (local_id == 0u) {
        group_sums[gl_WorkGroupID.x] = scratch[0];
    }
}
