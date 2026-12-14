#version 450

layout(local_size_x = 256, local_size_y = 1, local_size_z = 1) in;

layout(push_constant) uniform Parameters {
    uint count;
    float alpha;
} params;

layout(std430, binding = 0) readonly buffer InputX {
    float input_x[];
};

layout(std430, binding = 1) buffer OutputY {
    float output_y[];
};

void main() {
    uint index = gl_GlobalInvocationID.x;
    if (index < params.count) {
        output_y[index] = params.alpha * input_x[index] + output_y[index];
    }
}
