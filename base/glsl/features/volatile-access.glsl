#version 460 core

layout(std430, binding = 0) volatile buffer StatusBlock {
    uint statusRegister;
};

uvec2 pulseStatusRegister() {
    statusRegister = 0x1u;
    statusRegister = 0x2u;
    uint firstRead = statusRegister;
    uint secondRead = statusRegister;
    return uvec2(firstRead, secondRead);
}
