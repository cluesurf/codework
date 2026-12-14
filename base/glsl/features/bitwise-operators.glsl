#version 460 core

uvec4 bitwiseDemo() {
    uint maskA = 0xCu; // 1100
    uint maskB = 0xAu; // 1010
    uint andVal = maskA & maskB;        // 8  (1000)
    uint orVal = maskA | maskB;         // 14 (1110)
    uint xorVal = maskA ^ maskB;        // 6  (0110)
    uint notVal = (~maskA) & 0xFu;      // 3  (0011)
    return uvec4(andVal, orVal, xorVal, notVal);
}
