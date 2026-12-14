#version 460 core

uvec3 inspectBits(uint value) {
    uint popcount = uint(bitCount(value));
    int msb = findMSB(value);
    uint leadingZeros = (msb < 0) ? 32u : uint(31 - msb);
    uint rotated = (value << 4u) | (value >> 28u);
    return uvec3(popcount, leadingZeros, rotated); // (6, 24, 0x00000F50) for 0x000000F5
}
