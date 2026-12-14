#version 460 core
#extension GL_EXT_shader_explicit_arithmetic_types_int8 : require

u8vec2 wrappingBytes() {
    uint8_t sum = uint8_t(250u) + uint8_t(10u); // wraps mod 256 -> 4
    uint8_t diff = uint8_t(2u) - uint8_t(5u);   // wraps mod 256 -> 253
    return u8vec2(sum, diff);
}
