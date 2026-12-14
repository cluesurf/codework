#version 460 core
#extension GL_EXT_shader_explicit_arithmetic_types : require

void fixedWidthValues() {
    int8_t small = int8_t(127);              // 1 byte
    uint16_t port = uint16_t(65535u);        // 2 bytes
    int64_t counter = int64_t(1000000000000L); // 8 bytes
    bool ok = (small == int8_t(127)) && (port == uint16_t(65535u)) && (counter > int64_t(0));
}
