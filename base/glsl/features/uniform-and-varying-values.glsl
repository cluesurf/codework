#version 460 core

layout(local_size_x = 64) in;
layout(binding = 0) uniform ScaleParams {
    float scale; // uniform across every lane in the dispatch
    uint count;
};
layout(std430, binding = 1) buffer LaneOffsets {
    float offsets[]; // varying per-lane element
};

void main() {
    uint lane = gl_GlobalInvocationID.x;
    if (lane < count) {
        offsets[lane] *= scale;
    }
}
