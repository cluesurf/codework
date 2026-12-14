#version 460 core

layout(std430, binding = 0) readonly buffer BytePacket {
    uint length;
    uint bytes[]; // unsized trailing array member
} packet;

uint sumTrailingBytes() {
    uint total = 0u;
    for (uint i = 0u; i < packet.length; i++) {
        total += packet.bytes[i];
    }
    return total; // 100 for [10, 20, 30, 40]
}
