#version 460 core
// Compiled directly to SPIR-V and native GPU ISA with no interpreter
layout(local_size_x = 1) in;
layout(std430, binding = 0) writeonly buffer Message {
    uint ascii[11];
};

void main() {
    // "Hello, Ada!" encoded as ASCII bytes
    uint msg[11] = uint[11](72u, 101u, 108u, 108u, 111u, 44u, 32u, 65u, 100u, 97u, 33u);
    for (int i = 0; i < 11; i++) {
        ascii[i] = msg[i];
    }
}
