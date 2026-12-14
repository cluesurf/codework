#version 460 core

layout(local_size_x = 1) in;
layout(std430, binding = 0) writeonly buffer Status {
    uint exitCode;
    uint readyAscii[5];
};

void main() {
    // Execution always begins at main()
    readyAscii = uint[5](114u, 101u, 97u, 100u, 121u); // "ready"
    exitCode = 0u;
}
